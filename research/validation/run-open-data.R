# Run each branch independently. From the project root: Rscript research/validation/run-open-data.R
options(warn = 1, digits = 12)
set.seed(20261112)
base <- "research/validation"
inputs <- file.path(base, ".data")
materials <- list.files("research/materials", recursive = TRUE, full.names = TRUE)
material <- function(name) {
  hit <- materials[basename(materials) == name]
  stopifnot(length(hit) == 1L)
  hit
}
output <- data.frame(skill = character(), status = character(), data = character(),
                     evidence = character(), warnings = character())
run <- function(skill, data, expr) {
  notes <- character()
  result <- tryCatch(
    withCallingHandlers(force(expr), warning = function(w) {
      notes <<- c(notes, conditionMessage(w))
      invokeRestart("muffleWarning")
    }),
    error = function(e) e
  )
  failed <- inherits(result, "error")
  output[nrow(output) + 1L, ] <<- list(
    skill, if (failed) "needs-review" else "ran", data,
    if (failed) conditionMessage(result) else paste(names(result), signif(result, 8), sep = "=", collapse = "; "),
    paste(unique(notes), collapse = " | ")
  )
  print(tail(output, 1), row.names = FALSE)
  write.csv(output, file.path(base, "open-data-results.csv"), row.names = FALSE, fileEncoding = "UTF-8")
}
package_data <- function(name, package) {
  container <- new.env()
  data(list = name, package = package, envir = container)
  get(name, envir = container, inherits = FALSE)
}
digits_equal <- function(a, b, tol = 1e-7) {
  comparison <- all.equal(unname(a), unname(b), tolerance = tol, check.attributes = FALSE)
  if (!isTRUE(comparison)) stop(paste(comparison, collapse = "; "), call. = FALSE)
}

student <- function() read.csv(file.path(inputs, "student-por.csv"), sep = ";")
exercise <- function() {
  d <- student()
  d[d$G3 > 0, ]
}
features <- c("G1", "age", "studytime", "failures", "traveltime")
student_models <- function() {
  d <- exercise()
  d$pass <- as.integer(d$G3 >= 10)
  set.seed(20261112)
  rows <- sample.int(nrow(d), floor(.75 * nrow(d)))
  f <- reformulate(features, "pass")
  list(train = d[rows, ], test = d[-rows, ], formula = f)
}

run("la-independent-group-comparison", "UCI Student Performance / Portuguese", {
  d <- exercise()
  d <- d[d$school == "GP", ]
  a <- d$G3[d$schoolsup == "yes"]
  b <- d$G3[d$schoolsup == "no"]
  fit <- t.test(a, b)
  se <- sqrt(var(a) / length(a) + var(b) / length(b))
  digits_equal(as.numeric(fit$statistic), (mean(a) - mean(b)) / se)
  c(n_support = length(a), n_other = length(b), gap = mean(a) - mean(b), lo = fit$conf.int[1], hi = fit$conf.int[2])
})
run("la-paired-comparison", "UCI Student Performance / Portuguese", {
  d <- exercise()
  fit <- t.test(d$G3, d$G1, paired = TRUE)
  digits_equal(as.numeric(fit$statistic), as.numeric(t.test(d$G3 - d$G1)$statistic))
  c(n = nrow(d), mean_change = mean(d$G3 - d$G1), lo = fit$conf.int[1], hi = fit$conf.int[2])
})
run("la-binary-logistic-regression", "UCI Student Performance / Portuguese", {
  m <- student_models()
  fit <- glm(m$formula, m$train, family = binomial())
  stopifnot(fit$converged, all(is.finite(coef(fit))))
  digits_equal(fitted(fit), plogis(predict(fit)))
  c(n = nrow(m$train), grade1_OR = exp(coef(fit)[["G1"]]), residual_deviance = deviance(fit))
})
run("la-prediction", "UCI Student Performance / Portuguese", {
  m <- student_models()
  d <- student()
  d$pass <- as.integer(d$G3 >= 10)
  set.seed(20261112)
  rows <- sample.int(nrow(d), floor(.75 * nrow(d)))
  fit <- glm(m$formula, d[rows, ], family = binomial())
  p <- predict(fit, d[-rows, ], type = "response")
  y <- d$pass[-rows]
  brier <- mean((p - y)^2)
  baseline <- mean((mean(d$pass[rows]) - y)^2)
  stopifnot(fit$converged, brier < baseline)
  c(n_test = length(y), brier = brier, baseline_brier = baseline)
})
run("la-xai", "UCI Student Performance / Portuguese", {
  m <- student_models()
  fit <- glm(m$formula, m$train, family = binomial())
  loss <- function(d) mean((predict(fit, d, type = "response") - d$pass)^2)
  importance <- sapply(features, function(name) {
    mean(replicate(20, {
      d <- m$test
      d[[name]] <- sample(d[[name]])
      loss(d) - loss(m$test)
    }))
  })
  terms <- predict(fit, m$test[1, , drop = FALSE], type = "terms")
  digits_equal(sum(terms) + attr(terms, "constant"), as.numeric(predict(fit, m$test[1, , drop = FALSE])))
  c(G1_permutation_brier_increase = importance[["G1"]], first_case_G1_logit_contribution = terms[1, "G1"])
})
behavior <- function() {
  d <- read.csv(material("lms.csv"))
  scale(d[c("Freq_Course_View", "Freq_Forum_Consume", "Freq_Lecture_View", "Session_Count", "Active_Days")])
}
run("la-clustering", "lamethods/data2 lms.csv", {
  x <- behavior()
  fit <- kmeans(x, 3, nstart = 30)
  nearest <- apply(sapply(seq_len(3), function(k) rowSums(sweep(x, 2, fit$centers[k, ])^2)), 1, which.min)
  stopifnot(all(nearest == fit$cluster))
  sil <- cluster::silhouette(fit$cluster, dist(x))
  c(n = nrow(x), min_cluster = min(fit$size), mean_silhouette = mean(sil[, "sil_width"]))
})
run("la-lpa", "lamethods/data2 lms.csv", {
  suppressPackageStartupMessages(library(mclust))
  x <- behavior()
  fit <- mclust::Mclust(x, G = 1:4, modelNames = c("EEI", "VVI"), verbose = FALSE)
  digits_equal(rowSums(as.matrix(fit$z)), rep(1, nrow(x)))
  digits_equal(fit$bic, 2 * fit$loglik - fit$df * log(nrow(x)))
  c(n = nrow(x), profiles = fit$G, bic = fit$bic, min_posterior_max = min(1 - fit$uncertainty))
})
run("la-association-rules", "UCI Student Performance / Portuguese", {
  suppressPackageStartupMessages(library(arules))
  d <- student()
  sets <- cbind(school_support = d$schoolsup == "yes", family_support = d$famsup == "yes",
                activities = d$activities == "yes", internet = d$internet == "yes", pass = d$G3 >= 10)
  trx <- methods::as(sets, "transactions")
  rules <- arules::apriori(trx, parameter = list(supp = .05, conf = .5, minlen = 2, maxlen = 3),
                          control = list(verbose = FALSE))
  q <- arules::quality(rules)
  check <- arules::interestMeasure(rules, "support", transactions = trx, reuse = FALSE)
  digits_equal(q$support, check)
  c(n = length(trx), rules = length(rules), max_lift = max(q$lift))
})

run("la-knowledge-tracing", "BKT package simulation_data_500", {
  d <- BKT::simulation_data_500
  set.seed(20261112)
  users <- unique(d$student_id)
  held <- sample(users, floor(length(users) / 4))
  train <- d[!d$student_id %in% held, ]
  test <- d[d$student_id %in% held, ]
  fit <- BKT::fit(BKT::bkt(seed = 42, parallel = FALSE), data = train, num_fits = 5)
  pred <- BKT::predict_bkt(fit, data = test)
  p <- pred$correct_predictions
  stopifnot(nrow(pred) == nrow(test), all(is.finite(p)), all(p >= 0 & p <= 1))
  c(test_students = length(held), attempts = length(p), rmse = sqrt(mean((p - pred$correct)^2)),
    baseline_rmse = sqrt(mean((mean(train$correct) - pred$correct)^2)))
})

for (part in c("sequences.R", "networks-measurement.R", "other.R")) {
  source(file.path(base, part), encoding = "UTF-8")
}
