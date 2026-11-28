
testthat::test_that("robust learner trains and predicts", {
  regression_task <- mlr3::tsk("mtcars")
  robust_learner <- LearnerRegrLmrob$new()

  robust_learner$train(regression_task)
  predictions <- robust_learner$predict(regression_task)

  testthat::expect_equal(
    length(predictions$response),
    regression_task$nrow
  )

  testthat::expect_true(
    all(is.finite(predictions$response))
  )

  testthat::expect_true(
    is.finite(predictions$score(mlr3::msr("regr.mse")))
  )
})
