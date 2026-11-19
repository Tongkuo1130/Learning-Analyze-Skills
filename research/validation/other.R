run("la-linear-mixed-model", "lme4 sleepstudy (Bates et al.)", {
  d <- package_data("sleepstudy", "lme4")
  model <- lme4::lmer(Reaction ~ Days + (Days | Subject), d, REML = TRUE)
  fixed <- lme4::fixef(model)
  digits_equal(fixed, c(251.4051, 10.4673), tol = 1e-5)
  stopifnot(!lme4::isSingular(model), !length(model@optinfo$conv$lme4$messages))
  covariance <- unclass(as.matrix(lme4::VarCorr(model)$Subject))
  by_subject <- split(d, d$Subject)
  individual <- lapply(by_subject, function(s) lm(Reaction ~ Days, data = s))
  beta <- vapply(individual, coef, numeric(2))
  within_var <- sum(vapply(individual, deviance, numeric(1))) /
    sum(vapply(individual, df.residual, numeric(1)))
  x <- model.matrix(individual[[1]])
  stopifnot(all(vapply(individual, function(fit) {
    identical(unname(model.matrix(fit)), unname(x))
  }, logical(1))))
  independent_covariance <- cov(t(beta)) - within_var * solve(crossprod(x))
  digits_equal(fixed, rowMeans(beta))
  digits_equal(sigma(model)^2, within_var, tol = 1e-4)
  digits_equal(covariance, independent_covariance, tol = 1e-3)
  interval <- confint(model, parm = "Days", method = "Wald")
  c(subjects = length(unique(d$Subject)), n = nrow(d),
    days_effect = unname(fixed[2]), lower = interval[1], upper = interval[2],
    random_slope_sd = sqrt(covariance[2, 2]), residual_sd = sigma(model))
})

run("la-causal-inference", "Project STAR public data, AER::STAR", {
  d <- package_data("STAR", "AER")
  arms <- subset(d, stark %in% c("small", "regular") & !is.na(schoolidk))
  sample <- droplevels(subset(arms, is.finite(mathk)))
  groups <- split(sample, sample$schoolidk)
  counts <- vapply(groups, function(s) length(unique(s$stark)), integer(1))
  sample <- droplevels(sample[sample$schoolidk %in% names(counts[counts == 2L]), ])
  sample$small <- as.integer(sample$stark == "small")
  model <- lm(mathk ~ small + schoolidk, data = sample)
  # Frisch-Waugh-Lovell: the fixed-effect coefficient weights within-school
  # contrasts by n_small*n_regular/n_school. Complete observed outcomes only.
  strata <- lapply(split(sample, sample$schoolidk), function(s) {
    a <- s$mathk[s$small == 1]
    b <- s$mathk[s$small == 0]
    c(gap = mean(a) - mean(b), weight = length(a) * length(b) / nrow(s))
  })
  effects <- do.call(rbind, strata)
  estimate <- unname(coef(model)[["small"]])
  digits_equal(estimate, weighted.mean(effects[, "gap"], effects[, "weight"]))
  se <- sqrt(sandwich::vcovCL(model, cluster = sample$schoolidk)["small", "small"])
  critical <- qt(.975, nrow(effects) - 1L)
  missing_rate <- tapply(!is.finite(arms$mathk), arms$stark, mean)
  c(arm_rows = nrow(arms), n_complete = nrow(sample), schools = nrow(effects),
    missing_small = unname(missing_rate["small"]), missing_regular = unname(missing_rate["regular"]),
    observed_arm_difference = estimate, lower = estimate - critical * se,
    upper = estimate + critical * se)
})

run("la-educational-recommendation", "lamethods/data Events.xlsx, Moodle resource views", {
  # The archived workbook declares a one-cell dimension but has 95,627 rows.
  events <- as.data.frame(readxl::read_excel(material("Events.xlsx"), range = "A1:G95627"))
  keep <- events$Event.name %in% "Course module viewed" &
    events$Component %in% c("File", "URL", "Page", "Folder") &
    !is.na(events$timecreated) & !is.na(events$user) & !is.na(events$Event.context)
  d <- events[keep, c("user", "Event.context", "timecreated")]
  cutoff <- as.POSIXct("2019-10-01", tz = "UTC")
  history <- unique(d[d$timecreated < cutoff, 1:2])
  future <- unique(d[d$timecreated >= cutoff, 1:2])
  catalog <- sort(unique(history$Event.context), method = "radix")
  users <- sort(unique(history$user), method = "radix")
  stopifnot(length(catalog) >= 5, length(users) >= 2)
  train <- table(factor(history$user, levels = users),
                 factor(history$Event.context, levels = catalog)) > 0
  popularity <- colSums(train)
  similarity <- crossprod(train * 1) / sqrt(outer(popularity, popularity))
  diag(similarity) <- 0
  # Candidate proxy: observed pre-cutoff in this course, unviewed by this user.
  # Evaluate warm users who have at least one held-out click in that candidate set.
  observed <- future[future$user %in% users, ]
  coverage <- mean(observed$Event.context %in% catalog)
  positive <- split(observed$Event.context, observed$user)
  evaluate <- lapply(intersect(users, names(positive)), function(user) {
    prior <- train[match(user, users), ]
    candidates <- which(!prior)
    relevant <- intersect(catalog[candidates], positive[[user]])
    if (!length(relevant) || length(candidates) < 5L) return(NULL)
    scores <- round(colMeans(similarity[prior, , drop = FALSE]), 12)
    popularity_order <- candidates[order(-popularity[candidates], catalog[candidates], method = "radix")]
    model_order <- candidates[order(-scores[candidates], -popularity[candidates],
                                    catalog[candidates], method = "radix")]
    baseline <- catalog[head(popularity_order, 5)]
    suggested <- catalog[head(model_order, 5)]
    stopifnot(length(unique(suggested)) == 5L, !any(suggested %in% catalog[prior]))
    hit <- c(baseline = sum(baseline %in% relevant), model = sum(suggested %in% relevant))
    c(precision_base = unname(hit[1]) / 5, precision_model = unname(hit[2]) / 5,
      recall_base = unname(hit[1]) / length(relevant), recall_model = unname(hit[2]) / length(relevant))
  })
  metrics <- do.call(rbind, evaluate)
  stopifnot(nrow(metrics) > 1L, all(metrics >= 0), all(metrics <= 1))
  stopifnot(length(users) == 128L, nrow(metrics) == 99L, length(catalog) == 31L)
  digits_equal(coverage, 0.5161656267725468)
  c(users_in_history = length(users), evaluated_users = nrow(metrics),
    catalog = length(catalog), heldout_clicks_in_catalog = coverage, colMeans(metrics))
})

weekly_motivation <- function() {
  d <- as.data.frame(readxl::read_excel(material("Motivation.xlsx")))
  d <- d[order(d$Week), ]
  stopifnot(all(diff(d$Week) == 1), all(complete.cases(d)), nrow(d) > 30)
  d
}

run("la-graphical-var", "lamethods/data2 Motivation.xlsx, 111 weekly measures", {
  d <- weekly_motivation()
  x <- as.matrix(d[c("Ce", "Bs", "Ts")])
  # Fit a linear trend on these 111 weeks and scale the residual series.
  y <- scale(qr.resid(qr(cbind(1, d$Week)), x))
  colnames(y) <- colnames(x)
  n <- nrow(y)
  xlag <- y[-n, , drop = FALSE]
  ynow <- y[-1, , drop = FALSE]
  predictor <- cbind(1, xlag)
  reduced <- lm.fit(predictor, ynow)
  inverse_cov <- solve(cov(reduced$residuals))
  pcc <- -cov2cor(inverse_cov)
  diag(pcc) <- 0
  beta <- reduced$coefficients[-1, , drop = FALSE]
  radius <- max(Mod(eigen(beta, only.values = TRUE)$values))
  digits_equal(crossprod(predictor, reduced$residuals), matrix(0, ncol(predictor), ncol(ynow)))
  stopifnot(radius < 1, all(eigen(inverse_cov, symmetric = TRUE, only.values = TRUE)$values > 0))
  digits_equal(c(radius, beta["Ce", "Ce"], pcc["Ce", "Bs"]),
               c(0.5159294585, 0.5098421807, 0.2403712746))
  diagnostic <- vapply(seq_len(ncol(ynow)), function(i) {
    stats::Box.test(reduced$residuals[, i], lag = 4, type = "Ljung-Box")$p.value
  }, numeric(1))
  graph <- graphicalVAR::graphicalVAR(as.data.frame(y), nLambda = 12, scale = FALSE, verbose = FALSE)
  digits_equal(graph$PCC, t(graph$PCC))
  stopifnot(all(is.finite(graph$beta)), all(abs(graph$PCC) <= 1))
  c(weeks = n, lag_rows = n - 1L, spectral_radius = radius,
    lag1_Ce_to_Ce = beta["Ce", "Ce"], PCC_Ce_Bs = pcc["Ce", "Bs"],
    regularized_Ce_lag1 = graph$beta["Ce", "Ce_lag1"],
    min_unadjusted_Ljung_Box_p4 = min(diagnostic))
})

run("la-usem", "lamethods/data2 Motivation.xlsx, 111 weekly measures", {
  d <- weekly_motivation()
  x <- scale(qr.resid(qr(cbind(1, d$Week)), as.matrix(d[c("Ce", "Bs", "Ts")])))
  p <- ncol(x)
  y <- x[-1L, , drop = FALSE]
  lagged <- cbind(1, x[-nrow(x), , drop = FALSE])
  # A recursive, identified observed-variable uSEM. Ce, Bs, Ts is a fixed
  # identification order for the pilot; simultaneous residual effects fixed to zero.
  lag_coeff <- contemporaneous <- matrix(0, p, p)
  residual <- y
  for (i in seq_len(p)) {
    earlier <- seq_len(i - 1L)
    fit <- lm.fit(cbind(lagged, y[, earlier, drop = FALSE]), y[, i])
    stopifnot(fit$rank == p + i)
    lag_coeff[i, ] <- fit$coefficients[1L + seq_len(p)]
    contemporaneous[i, earlier] <- fit$coefficients[p + 1L + earlier]
    residual[, i] <- fit$residuals
  }
  reduced_form <- solve(diag(p) - contemporaneous, lag_coeff)
  unrestricted_var <- t(lm.fit(lagged, y)$coefficients[-1, , drop = FALSE])
  digits_equal(reduced_form, unrestricted_var)
  sigma <- cov(residual)
  digits_equal(sigma - diag(diag(sigma)), matrix(0, p, p))
  radius <- max(Mod(eigen(reduced_form, only.values = TRUE)$values))
  stopifnot(radius < 1, all(diag(sigma) > 0))
  digits_equal(c(contemporaneous[2, 1], lag_coeff[2, 1]), c(0.2460325724, -0.0738063138))
  model <- pompom::uSEM(p, x, lag.order = 1, verbose = FALSE, trim = FALSE)
  stopifnot(lavaan::lavInspect(model, "converged"))
  c(weeks = nrow(x), lag_rows = nrow(y), spectral_radius = radius,
    contemporaneous_Ce_to_Bs = contemporaneous[2, 1],
    lag_Ce_to_Bs = lag_coeff[2, 1], pompom_free_parameters = lavaan::fitMeasures(model, "npar")[[1]])
})
