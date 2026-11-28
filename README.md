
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

## Related Work

- [mlr3](https://mlr3.mlr-org.com/) — Machine learning
  framework.
- [robustbase](https://cran.r-project.org/package=robustbase) —
  Provides `lmrob()` for robust linear regression.
- [Course project wiki](https://github.com/tdhock/2026-08-aa-grande-echelle/wiki/projets) —
  TP9 learner proposals.
