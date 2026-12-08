#' Robust Linear Regression Learner
#'
#' Regression learner using [robustbase::lmrob()].
#'
#' @description
#' Fits a robust linear regression model using MM-estimation.
#'
#' @section Initial parameter values:
#' - `max_it`: 50, maximum number of IRWLS iterations.
#' - `tuning_psi`: 4.685061, tuning constant for the bisquare
#'   psi function.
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
      default_max_iterations <- 50L
      default_tuning_psi <- 4.685061

      parameter_set <- paradox::ps(
        max_it = paradox::p_int(
          lower = 1L,
          default = default_max_iterations,
          tags = "train"
        ),
        tuning_psi = paradox::p_dbl(
          lower = 0.1,
          default = default_tuning_psi,
          tags = "train"
        )
      )

      parameter_set$set_values(
        max_it = default_max_iterations,
        tuning_psi = default_tuning_psi
      )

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
      tuning_psi <- self$param_set$values$tuning_psi

      model_control <- robustbase::lmrob.control(
        max.it = max_iterations,
        tuning.psi = tuning_psi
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
