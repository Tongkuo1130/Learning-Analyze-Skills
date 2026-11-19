mooc_edges <- function() {
  d <- read.csv(material("DLT1 Edgelist.csv"), check.names = FALSE)
  keep <- complete.cases(d[c("Sender", "Receiver")]) & d$Sender != d$Receiver
  d[keep, , drop = FALSE]
}

mooc_graph <- function() {
  d <- mooc_edges()
  roster <- read.csv(material("DLT1 Nodes.csv"))
  vertices <- unique(c(as.character(roster$UID), as.character(d$Sender), as.character(d$Receiver)))
  g <- igraph::graph_from_data_frame(d[c("Sender", "Receiver")], directed = TRUE,
                                     vertices = data.frame(name = vertices))
  igraph::simplify(g, remove.multiple = TRUE, remove.loops = TRUE)
}

run("la-sna", "lamethods/data DLT1 MOOC forum", {
  d <- mooc_edges()
  g <- mooc_graph()
  n <- igraph::vcount(g)
  m <- nrow(unique(d[c("Sender", "Receiver")]))
  stopifnot(n == 445L, m == 1936L, igraph::ecount(g) == m, sum(igraph::degree(g, mode = "out")) == m)
  density <- igraph::edge_density(g)
  digits_equal(density, m / (n * (n - 1)))
  c(vertices = n, directed_dyads = m, density = density, largest_in_degree = max(igraph::degree(g, mode = "in")))
})

run("la-community-detection", "lamethods/data DLT1 MOOC forum", {
  g <- igraph::as_undirected(mooc_graph(), mode = "collapse")
  set.seed(20261112)
  partition <- igraph::cluster_louvain(g)
  group <- igraph::membership(partition)
  n <- igraph::vcount(g)
  m <- igraph::ecount(g)
  edge <- igraph::as_edgelist(g, names = FALSE)
  degree <- igraph::degree(g)
  within <- sum(group[edge[, 1]] == group[edge[, 2]]) / m
  expected <- sum((as.numeric(tapply(degree, group, sum)) / (2 * m))^2)
  stopifnot(length(group) == n)
  digits_equal(igraph::modularity(partition), within - expected)
  c(vertices = n, communities = length(unique(group)), modularity = within - expected)
})

run("la-temporal-network", "lamethods/data DLT1 MOOC forum", {
  d <- mooc_edges()
  times <- as.POSIXct(d$Timestamp, format = "%m/%d/%y %H:%M", tz = "UTC")
  keep <- !is.na(times)
  d <- d[keep, , drop = FALSE]
  times <- times[keep]
  week <- floor(as.numeric(difftime(times, min(times), units = "days")) / 7)
  windows <- split(seq_len(nrow(d)), week)
  stopifnot(sum(lengths(windows)) == nrow(d), length(windows) > 1)
  n <- igraph::vcount(mooc_graph())
  counts <- vapply(windows, function(i) nrow(unique(d[i, c("Sender", "Receiver")])), integer(1))
  stopifnot(all(counts <= lengths(windows)), length(counts) == 11L,
            counts[[1]] == 451L, max(counts) == 451L)
  c(events = nrow(d), undated_events = sum(!keep), weeks = length(windows),
    first_week_density = counts[[1]] / (n * (n - 1)), peak_week_dyads = max(counts))
})

dialogue_codes <- c("Data", "Technical.Constraints", "Performance.Parameters",
                    "Client.and.Consultant.Requests", "Design.Reasoning", "Collaboration")
dialogue_units <- c("Condition", "UserName")
dialogue_sessions <- c("Condition", "GroupName", "ActivityNumber")

run("la-ena", "rENA RS.data / RescuShell", {
  d <- as.data.frame(rENA::RS.data)
  accum <- rENA::ena.accumulate.data(units = d[dialogue_units],
                                     conversation = d[dialogue_sessions],
                                     codes = d[dialogue_codes], window.size.back = 7)
  model <- rENA::ena.make.set(enadata = accum)
  n <- nrow(unique(d[dialogue_units]))
  counts <- as.matrix(model$connection.counts)
  stopifnot(n == 48L, nrow(model$points) == n, nrow(counts) == n,
            ncol(counts) == choose(length(dialogue_codes), 2), all(counts >= 0))
  c(lines = nrow(d), units = n, undirected_connections = ncol(counts))
})

run("la-ona", "ona RS.data / RescuShell", {
  d <- as.data.frame(ona::RS.data)
  rule <- tma::conversation_rules(Condition %in% UNIT$Condition &
                                  GroupName %in% UNIT$GroupName &
                                  ActivityNumber %in% UNIT$ActivityNumber)
  ctx <- tma::contexts(data.table::as.data.table(d), units_by = dialogue_units, hoo_rules = rule)
  accum <- tma::accumulate_contexts(ctx, codes = dialogue_codes,
    decay.function = tma::decay(tma::simple_window, window_size = 7), return.ena.set = FALSE)
  model <- ona::model(accum)
  n <- nrow(unique(d[dialogue_units]))
  counts <- as.matrix(model$connection.counts)
  stopifnot(n == 48L, nrow(model$points) == n, nrow(counts) == n,
            ncol(counts) == length(dialogue_codes)^2, all(counts >= 0))
  c(lines = nrow(d), units = n, ordered_connections = ncol(counts))
})

run("la-text-analytics", "lamethods/data2 feedback df.csv", {
  d <- read.csv(material("df.csv"), stringsAsFactors = FALSE)
  comments <- d$Student_comment
  comments <- comments[!is.na(comments) & nzchar(trimws(comments))]
  tokens <- strsplit(tolower(gsub("[^a-zA-Z ]", " ", comments)), "[[:space:]]+")
  tokens <- lapply(tokens, function(x) x[nzchar(x)])
  counts <- sort(table(unlist(tokens)), decreasing = TRUE)
  df <- table(unlist(lapply(tokens, unique)))
  stopifnot(sum(counts) == sum(lengths(tokens)), all(df <= length(tokens)),
            sum(df) == sum(lengths(lapply(tokens, unique))))
  idf <- log(length(tokens) / df)
  stopifnot(all(is.finite(idf)), all(idf >= 0))
  course_tf <- vapply(tokens, function(x) sum(x == "course") / length(x), numeric(1))
  stopifnot(sum(course_tf > 0) == df[["course"]], length(tokens) == 100L,
            sum(counts) == 2310L, length(counts) == 468L, df[["course"]] == 71L)
  c(documents = length(tokens), tokens = sum(counts), vocabulary = length(counts),
    course_document_frequency = df[["course"]], max_course_tfidf = max(course_tf) * idf[["course"]])
})

holzinger <- function() package_data("HolzingerSwineford1939", "lavaan")
test_items <- paste0("x", 1:9)
measurement_model <- "
  visual  =~ x1 + x2 + x3
  textual =~ x4 + x5 + x6
  speed   =~ x7 + x8 + x9
"

run("la-efa", "lavaan HolzingerSwineford1939", {
  x <- holzinger()[test_items]
  fit <- factanal(x, factors = 3, rotation = "promax")
  load <- unclass(fit$loadings)
  stopifnot(all(dim(load) == c(9L, 3L)), all(is.finite(load)), all(fit$uniquenesses > 0),
            all(fit$uniquenesses < 1))
  c(n = nrow(x), factors = ncol(load), min_uniqueness = min(fit$uniquenesses), p_fit = fit$PVAL)
})

run("la-cfa", "lavaan HolzingerSwineford1939", {
  d <- holzinger()
  fit <- lavaan::cfa(measurement_model, data = d)
  indices <- lavaan::fitMeasures(fit, c("chisq", "df", "cfi", "rmsea"))
  stopifnot(lavaan::lavInspect(fit, "converged"), indices[["df"]] == 24L)
  digits_equal(indices[["chisq"]], 85.30552, tol = 0.0001)
  c(n = nrow(d), indices)
})

run("la-sem", "lavaan HolzingerSwineford1939", {
  d <- holzinger()
  fit <- lavaan::sem(paste(measurement_model, "speed ~ visual + textual"), data = d)
  est <- lavaan::parameterEstimates(fit)
  paths <- est[est$op == "~" & est$lhs == "speed", ]
  stopifnot(lavaan::lavInspect(fit, "converged"), nrow(paths) == 2L, all(is.finite(paths$se)))
  # Reparameterizing a saturated latent covariance matrix preserves the fit.
  cfa <- lavaan::cfa(measurement_model, data = d)
  latent <- lavaan::lavInspect(cfa, "cov.lv")
  predictors <- c("visual", "textual")
  ref <- as.numeric(solve(latent[predictors, predictors], latent[predictors, "speed"]))
  digits_equal(paths$est[match(predictors, paths$rhs)], ref, tol = 0.00001)
  digits_equal(lavaan::fitMeasures(fit, "logl"), lavaan::fitMeasures(cfa, "logl"), tol = 0.000001)
  c(n = nrow(d), cfi = lavaan::fitMeasures(fit, "cfi")[[1]],
    visual_speed_path = paths$est[paths$rhs == "visual"],
    textual_speed_path = paths$est[paths$rhs == "textual"])
})

run("la-psychological-network", "lavaan HolzingerSwineford1939", {
  x <- holzinger()[test_items]
  s <- cor(x)
  w <- qgraph::EBICglasso(s, n = nrow(x), gamma = 0.5)
  digits_equal(w, t(w))
  stopifnot(all(diag(w) == 0), all(abs(w) <= 1), any(w != 0))
  c(n = nrow(x), nonzero_edges = sum(w[upper.tri(w)] != 0), max_abs_partial = max(abs(w)))
})

run("la-ega", "lavaan HolzingerSwineford1939", {
  x <- holzinger()[test_items]
  set.seed(20261112)
  fit <- EGAnet::EGA(x, plot.EGA = FALSE, verbose = FALSE)
  stopifnot(length(fit$wc) == ncol(x), all(!is.na(fit$wc)),
            length(unique(fit$wc)) == fit$n.dim)
  c(n = nrow(x), variables = ncol(x), dimensions = fit$n.dim)
})

run("la-irt", "mirt LSAT7 / Chalmers 2012 section 4.1", {
  x <- mirt::expand.table(package_data("LSAT7", "mirt"))
  fit <- mirt::mirt(x, 1, itemtype = "2PL", quadpts = 40L, verbose = FALSE)
  ll <- as.numeric(mirt::logLik(fit))
  loadings <- as.numeric(summary(fit, verbose = FALSE)$rotF)
  stopifnot(mirt::extract.mirt(fit, "converged"),
            max(abs(loadings - c(.504, .536, .705, .412, .400))) < .01)
  warning("Published loadings match within 0.01; the historical log-likelihood does not match this 2PL implementation.")
  c(n = nrow(x), items = ncol(x), logLik = ll, reference_logLik = -2657.038)
})

run("la-cognitive-diagnosis", "GDINA frac20 / Ma & de la Torre 2020 section 6", {
  x <- GDINA::realdata_Tatsuoka1990
  fit <- GDINA::GDINA(dat = x$dat, Q = x$Q, model = "DINA", att.dist = "higher.order",
                       higher.order = list(model = "1PL", InterceptRange = c(-5, 5), nquad = 49),
                       control = list(conv.crit = 1e-6), verbose = 0)
  classes <- as.numeric(coef(fit, what = "catprob")[[1]])
  p <- sort(unique(classes))
  stopifnot(nrow(x$dat) == 536L, ncol(x$dat) == nrow(x$Q), length(p) == 2L,
            all(is.finite(p)), max(abs(p - c(.04, .90))) < .025)
  c(n = nrow(x$dat), items = ncol(x$dat), item1_unmastered = p[1], item1_mastered = p[2])
})
