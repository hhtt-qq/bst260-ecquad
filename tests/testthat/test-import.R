
testthat::test_that("AI data import is valid", {
  
  path <- system.file(
    "extdata", "ai.csv",
    package = "ecquad"
  )
  
  testthat::expect_true(file.exists(path))
  
  dat <- read.csv(path)
  
  testthat::expect_equal(nrow(dat), 30)
  testthat::expect_equal(length(unique(dat$x)), 30)
  testthat::expect_false(anyNA(dat))
  testthat::expect_equal(
    dat$x,
    seq(-7.5, 7, by = 0.5)
  )
})
