# Sequence, Markov and process branches for run-open-data.R.
sequence_panel <- function() {
  x <- as.data.frame(readxl::read_excel(material("SequenceEngagementAchievement.xlsx")))
  x <- x[order(x$UserID, x$Sequence), ]
  stopifnot(!anyDuplicated(x[c("UserID", "Sequence")]), all(table(x$UserID) == 8),
            all(x$Sequence == rep(1:8, length.out = nrow(x))))
  x
}

panel_matrix <- function(x, field) {
  matrix(x[[field]], ncol = 8, byrow = TRUE, dimnames = list(unique(x$UserID), as.character(1:8)))
}

as_sequence <- function(x) {
  suppressMessages(TraMineR::seqdef(as.data.frame(x), alphabet = sort(unique(as.vector(x)))))
}

edit_distance <- function(a, b) {
  cost <- outer(0:length(a), 0:length(b), "+")
  for (i in seq_along(a)) {
    for (j in seq_along(b)) {
      cost[i + 1, j + 1] <- min(cost[i, j + 1] + 1, cost[i + 1, j] + 1,
                                cost[i, j] + 2 * (a[i] != b[j]))
    }
  }
  cost[length(a) + 1, length(b) + 1]
}

om_dist <- function(x) {
  as.matrix(TraMineR::seqdist(x, method = "OM", sm = "CONSTANT", indel = 1))
}

check_distance <- function(d, n) {
  stopifnot(identical(dim(d), c(n, n)), all(is.finite(d)), all(d >= 0),
            isSymmetric(unname(d)), all(diag(d) == 0))
}

run("la-sequence-analysis", "lamethods/data Chapter 10 engagement sequences", {
  x <- panel_matrix(sequence_panel(), "Engagement")
  seqs <- as_sequence(x)
  d <- om_dist(seqs)
  check_distance(d, nrow(x))
  for (j in 2:8) digits_equal(d[1, j], edit_distance(x[1, ], x[j, ]))
  membership <- cutree(hclust(as.dist(d), method = "average"), k = 3)
  sil <- cluster::silhouette(membership, as.dist(d))
  c(sequences = nrow(x), stages = ncol(x), paths = nrow(unique(x)),
    min_cluster = min(table(membership)), mean_silhouette = mean(sil[, "sil_width"]))
})

run("la-sequential-patterns", "lamethods/data Chapter 10 engagement sequences", {
  x <- panel_matrix(sequence_panel(), "Engagement")
  # Single-state events, length-2 patterns with gaps allowed.
  indexes <- combn(ncol(x), 2L)
  covered <- apply(x, 1, function(row) {
    unique(paste(row[indexes[1, ]], row[indexes[2, ]], sep = ">"))
  }, simplify = FALSE)
  support <- sort(table(unlist(covered)) / nrow(x), decreasing = TRUE)
  a <- "Active"
  b <- "Disengaged"
  direct <- apply(x, 1, function(row) {
    first <- which(row == a)
    last <- which(row == b)
    length(first) > 0L && length(last) > 0L && min(first) < max(last)
  })
  digits_equal(as.numeric(support[paste(a, b, sep = ">")]), mean(direct))
  stopifnot(all(support <= 1), all(support >= 0))
  c(sequences = nrow(x), patterns_support_ge_0.2 = sum(support >= .2),
    active_to_disengaged_support = mean(direct), max_support = as.numeric(support[1]))
})

read_roles <- function() {
  role_file <- materials[grepl("12_longitudinalRoles[/\\\\]simulated_roles[.]csv$", materials)]
  stopifnot(length(role_file) == 1L)
  d <- read.csv(role_file)
  stopifnot(!anyDuplicated(d$ID))
  x <- as.matrix(d[grep("^Role_", names(d))])
  stopifnot(ncol(x) == 20L, !anyNA(x))
  x
}

run("la-observed-markov", "lamethods/data Chapter 12 simulated roles", {
  x <- read_roles()
  s <- as_sequence(x)
  fit <- seqHMM::build_mm(observations = s)
  labels <- sort(unique(as.vector(x)))
  counts <- table(factor(as.vector(x[, -ncol(x)]), levels = labels),
                  factor(as.vector(x[, -1]), levels = labels))
  starts <- table(factor(x[, 1], levels = labels)) / nrow(x)
  chapter_order <- c("Isolate", "Mediator", "Leader")
  published <- matrix(c(.4231, .478, .0987, .1900, .563, .2467, .0469, .428, .5252), 3, byrow = TRUE)
  display_tolerance <- matrix(c(.00005, .0005, .00005, .00005, .0005, .00005, .00005, .0005, .00005),
                              3, byrow = TRUE)
  stopifnot(all(rowSums(counts) > 0L))
  empirical <- prop.table(counts, 1L)
  stopifnot(all(abs(empirical[chapter_order, chapter_order] - published) <= display_tolerance))
  digits_equal(as.numeric(starts[chapter_order]), c(.375, .355, .270))
  digits_equal(as.matrix(fit$transition_probs), unclass(empirical))
  digits_equal(as.numeric(fit$initial_probs), as.numeric(starts))
  c(sequences = nrow(x), transitions = sum(counts), published_values_matched = 12,
    leader_to_leader = empirical["Leader", "Leader"])
})

check_markov_fit <- function(builder) {
  fits <- lapply(1:3, function(index) {
    set.seed(20261112 + index)
    initial <- builder()
    start <- as.numeric(logLik(initial))
    fit <- seqHMM::fit_model(initial)
    end <- as.numeric(logLik(fit$model))
    stopifnot(is.finite(start), is.finite(end), end >= start - 1e-5)
    list(model = fit$model, start = start, end = end)
  })
  values <- vapply(fits, function(fit) fit$end, numeric(1))
  best <- fits[[which.max(values)]]
  transition <- best$model$transition_probs
  matrices <- if (is.list(transition)) transition else list(transition)
  for (m in matrices) {
    stopifnot(all(is.finite(m)), all(m >= 0))
    digits_equal(rowSums(m), rep(1, nrow(m)), tol = 1e-6)
  }
  if (inherits(best$model, "mhmm")) {
    posterior <- as.data.frame(seqHMM::posterior_cluster_probabilities(best$model))
    if (all(c("id", "cluster", "probability") %in% names(posterior))) {
      stopifnot(all(table(posterior$id) == 2L))
      totals <- tapply(posterior$probability, posterior$id, sum)
    } else {
      posterior$id <- NULL
      stopifnot(ncol(posterior) == 2L)
      totals <- rowSums(as.matrix(posterior))
    }
    digits_equal(as.numeric(totals), rep(1, length(totals)), tol = 1e-6)
  }
  c(initial_loglik = best$start, fitted_loglik = best$end, start_spread = max(values) - min(values))
}

run("la-hidden-markov", "lamethods/data Chapter 12 simulated roles", {
  x <- read_roles()
  s <- as_sequence(x)
  c(sequences = nrow(x), hidden_states = 2,
    check_markov_fit(function() seqHMM::build_hmm(observations = s, n_states = 2)))
})

run("la-mixture-markov", "lamethods/data Chapter 12 simulated roles", {
  x <- read_roles()
  s <- as_sequence(x)
  c(sequences = nrow(x), clusters = 2,
    check_markov_fit(function() seqHMM::build_mmm(observations = s, n_clusters = 2)))
})

run("la-mixture-hidden-markov", "lamethods/data Chapter 12 simulated roles", {
  x <- read_roles()
  s <- as_sequence(x)
  c(sequences = nrow(x), clusters = 2, states_per_cluster = 2,
    check_markov_fit(function() seqHMM::build_mhmm(observations = s, n_states = c(2, 2))))
})

sequence_channels <- function() {
  x <- sequence_panel()
  lapply(c("Engagement", "AchievementNtile"), function(field) as_sequence(panel_matrix(x, field)))
}

run("la-multichannel-sequence-distance", "lamethods/data Chapter 13 aligned engagement and achievement", {
  channels <- sequence_channels()
  costs <- lapply(channels, TraMineR::seqsubm, method = "CONSTANT")
  distance <- as.matrix(TraMineR::seqMD(channels, sm = costs, what = "diss", method = "OM", cweight = c(1, 1)))
  n <- nrow(channels[[1]])
  check_distance(distance, n)
  reversed <- as.matrix(TraMineR::seqMD(rev(channels), sm = rev(costs), what = "diss",
                                       method = "OM", cweight = c(1, 1)))
  digits_equal(distance, reversed)
  fit <- cutree(hclust(as.dist(distance), method = "average"), 3)
  c(sequences = n, channels = length(channels), min_cluster = min(table(fit)),
    mean_silhouette = mean(cluster::silhouette(fit, as.dist(distance))[, "sil_width"]))
})

run("la-multichannel-hidden-markov", "lamethods/data Chapter 13 aligned engagement and achievement", {
  channels <- sequence_channels()
  c(sequences = nrow(channels[[1]]), channels = length(channels), hidden_states = 2,
    check_markov_fit(function() seqHMM::build_hmm(observations = channels, n_states = 2)))
})

run("la-vasstra", "lamethods/data LongitudinalEngagement.csv", {
  d <- read.csv(material("LongitudinalEngagement.csv"))
  d <- d[order(d$UserID, d$Sequence), ]
  stopifnot(!anyDuplicated(d[c("UserID", "Sequence")]), all(table(d$UserID) == 8),
            all(d$Sequence == rep(1:8, length.out = nrow(d))))
  x <- scale(log1p(d[c("Freq_Course_View", "Freq_Forum_Consume", "Freq_Lecture_View", "Session_Count", "Active_Days")]))
  fit <- mclust::Mclust(x, G = 1:4, modelNames = c("EEI", "VVI"), verbose = FALSE)
  stopifnot(fit$G >= 2L)
  digits_equal(rowSums(as.matrix(fit$z)), rep(1, nrow(x)))
  d$state <- paste0("S", fit$classification)
  x <- panel_matrix(d, "state")
  distance <- om_dist(as_sequence(x))
  check_distance(distance, nrow(x))
  membership <- cutree(hclust(as.dist(distance), method = "average"), 3)
  c(students = nrow(x), stage_records = nrow(d), latent_states = fit$G,
    uncertain_states_below_0.7 = sum(1 - fit$uncertainty < .7),
    min_trajectory_cluster = min(table(membership)))
})

run("la-process-mining", "lamethods/data Chapter 1 Moodle Events.xlsx", {
  d <- as.data.frame(readxl::read_excel(material("Events.xlsx")))
  d <- d[complete.cases(d[c("user", "timecreated", "Action")]), ]
  d$time <- as.POSIXct(d$timecreated, tz = "UTC")
  stopifnot(!anyNA(d$time))
  d <- d[order(d$user, d$time, seq_len(nrow(d))), ]
  day <- as.Date(d$time, tz = "UTC")
  cases <- split(seq_len(nrow(d)), interaction(d$user, day, drop = TRUE))
  variants <- table(vapply(cases, function(i) paste(d$Action[i], collapse = ">"), character(1)))
  events_by_case <- lengths(cases)
  links <- unlist(lapply(cases, function(i) {
    if (length(i) < 2) return(character())
    paste(d$Action[head(i, -1L)], d$Action[tail(i, -1L)], sep = ">")
  }), use.names = FALSE)
  dfg <- sort(table(links), decreasing = TRUE)
  stopifnot(sum(dfg) == nrow(d) - length(cases), sum(variants) == length(cases))
  elapsed <- vapply(cases, function(i) as.numeric(difftime(tail(d$time[i], 1), d$time[i][1], units = "mins")), numeric(1))
  first_edge <- names(dfg)[1]
  independent <- sum(vapply(cases, function(i) {
    if (length(i) < 2L) return(0L)
    a <- d$Action[i]
    sum(paste(a[-length(a)], a[-1], sep = ">") == first_edge)
  }, integer(1)))
  stopifnot(independent == as.numeric(dfg[1]))
  c(students = length(unique(d$user)), student_days = length(cases), events = sum(events_by_case),
    distinct_edges = length(dfg), edge_occurrences = sum(dfg), variants = length(variants),
    repeat_actions = sum(grepl("^(.+)>\\1$", links)),
    timestamp_ties = sum(duplicated(d[c("user", "time")])),
    median_elapsed_minutes = median(elapsed[events_by_case > 1L]))
})
