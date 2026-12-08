
# mlr3lmrob

Robust linear regression learner for the mlr3 machine learning
framework, using `robustbase::lmrob()`.

## Installation

Install the package from GitHub:

```r
install.packages("remotes")
remotes::install_github("AdamG-wizz/mlr3lmrob")
```

## Usage

```r
library(mlr3lmrob)

regression_task <- mlr3::tsk("mtcars")
robust_learner <- LearnerRegrLmrob$new()

robust_learner$train(regression_task)

predictions <- robust_learner$predict(regression_task)
predictions$score(mlr3::msr("regr.mse"))
```

## Documentation

The package documentation is available online:

- [Documentation website](https://mlr3lmrob.netlify.app/)
- [Learner reference](https://mlr3lmrob.netlify.app/reference/LearnerRegrLmrob.html)
- [Benchmark results](https://mlr3lmrob.netlify.app/articles/benchmark.html)

## Related Work

- [mlr3](https://mlr3.mlr-org.com/) — Machine learning
  framework.
- [robustbase](https://cran.r-project.org/package=robustbase) —
  Provides `lmrob()` for robust linear regression.
