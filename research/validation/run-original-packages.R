# Verify original R packages against the first Python pilot.
base <- "research/validation"
files <- list.files("research/materials", recursive = TRUE, full.names = TRUE)
find <- function(name) {
  matches <- files[basename(files) == name]
  stopifnot(length(matches) == 1)
  matches
}
pilot <- jsonlite::read_json(file.path(base, "pilot-results.json"), simplifyVector = TRUE)
archive <- new.env()
load(find("group_regulation.rda"), envir = archive)
relative <- tna::tna(archive$group_regulation)
frequency <- tna::ftna(archive$group_regulation)
same <- function(a, b) stopifnot(isTRUE(all.equal(as.numeric(a), as.numeric(b), tolerance = 1e-7)))
stopifnot(identical(as.character(relative$labels), pilot$transitions$states))
same(frequency$weights, pilot$transitions$frequency_matrix)
same(relative$weights, pilot$transitions$probability_matrix)

x <- scale(readxl::read_excel(find("Motivation.xlsx"))[c("Ce", "Bs", "Ts")])
original <- list(
  RQA = crqa::crqa(x[, 1], x[, 1], radius = .75, tw = 1, rr_denom = "valid"),
  CRQA = crqa::crqa(x[, 1], x[, 2], radius = .75, method = "crqa"),
  MdRQA = crqa::crqa(x, x, radius = .75, method = "mdcrqa", tw = 1, rr_denom = "valid")
)
refs <- list(pilot$recurrence$RQA_Ce_radius_0.75,
             pilot$recurrence$CRQA_Ce_Bs_radius_0.75,
             pilot$recurrence$MdRQA_radius_sensitivity[["0.75"]])
metrics <- data.frame(
  method = names(original),
  RR = vapply(original, function(model) model$RR, numeric(1)),
  DET = vapply(original, function(model) model$DET, numeric(1)),
  mean_diagonal = vapply(original, function(model) model$L, numeric(1))
)
same(metrics$RR, vapply(refs, function(result) result$RR_percent, numeric(1)))
same(metrics$DET, vapply(refs, function(result) result$DET_percent, numeric(1)))
same(metrics$mean_diagonal, vapply(refs, function(result) result$mean_diagonal, numeric(1)))
write.csv(metrics, file.path(base, "original-package-results.csv"), row.names = FALSE)
cat("tna and ftna each match all 81 weights in the archived first pilot.\n")
print(metrics)
