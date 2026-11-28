
#' Robust Linear Regression Learner
#'
#' Regression learner using [robustbase::lmrob()].
#'
#' @description
#' Fits a robust linear regression model using MM-estimation.
#'
#' @examples
#' task <- mlr3::tsk("mtcars")
#' learner <- LearnerRegrLmrob$new()
#' learner$train(task)
#' prediction <- learner$predict(task)
#' prediction$score(mlr3::msr("regr.mse"))
#'
#' @importFrom R6 R6Class
#' @importFrom mlr3 LearnerRegr
#' @importFrom paradox ps
#' @importFrom robustbase lmrob
#' @importFrom stats predict
#' @export
LearnerRegrLmrob <- R6::R6Class(
  "LearnerRegrLmrob",
  inherit = mlr3::LearnerRegr,

  public = list(
    #' @description
    #' Create a robust linear regression learner.
    initialize = function() {
      parameter_set <- paradox::ps(
        max_it = paradox::p_int(
          lower = 1L,
          default = 50L,
          tags = "train"
        )
      )

      parameter_set$set_values(max_it = 50L)

      super$initialize(
        id = "regr.lmrob",
        feature_types = c("integer", "numeric"),
        predict_types = "response",
        packages = "robustbase",
        param_set = parameter_set,
        properties = character(),
        label = "Robust Linear Regression",
        man = "mlr3lmrob::LearnerRegrLmrob"
      )
    }
  ),

  private = list(
    .train = function(task) {
      max_iterations <- self$param_set$values$max_it

      model_control <- robustbase::lmrob.control(
        max.it = max_iterations
      )

      robustbase::lmrob(
        formula = task$formula(),
        data = task$data(),
        control = model_control
      )
    },

    .predict = function(task) {
      prediction_data <- task$data(
        cols = task$feature_names
      )

      predicted_values <- stats::predict(
        self$model,
        newdata = prediction_data
      )

      list(response = unname(predicted_values))
    }
  )
)
