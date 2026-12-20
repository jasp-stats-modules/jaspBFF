test_that("The one-sample Z summary reports the maximum Bayes factor on the BF10 scale", {
  options <- jaspTools::analysisOptions("bffOneSampleZTest")
  options$zStatistic <- 2.5
  options$sampleSize <- 50
  options$alternativeHypothesis <- "equal"
  options$priorDispersionR <- 1
  options$bayesFactorType <- "BF10"
  options$plotBayesFactorFunction <- FALSE

  results <- jaspTools::runAnalysis("bffOneSampleZTest", options = options, view = FALSE)
  expect_equal(results$status, "complete")
  row <- results$results$summaryTable$data[[1]]
  fit <- BFF::z_test_BFF(z_stat = 2.5, n = 50, one_sample = TRUE, alternative = "two.sided", r = 1)
  expect_equal(row$bf, exp(fit$log_bf_h1))
  expect_equal(row$priorMode, fit$omega_h1)
})
