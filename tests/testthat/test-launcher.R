test_that("launcherSubmitR() forwards submission queues to the launcher (#254)", {
  local_edition(3)

  local_mocked_bindings(
    callLauncherFun = function(fname, ...) list(fname = fname, ...)
  )

  job <- launcherSubmitR("test.R", cluster = "Slurm", queues = "mpi")
  expect_identical(job$fname, "launcher.submitJob")
  expect_identical(job$cluster, "Slurm")
  expect_identical(job$queues, "mpi")
  expect_null(launcherSubmitR("test.R")$queues)
})

test_that("launcherSubmitR() keeps legacy launcher arguments when checks are off", {
  local_edition(3)
  withr::local_options(list(rstudioapi.checkApiArguments = FALSE))

  submit <- function(args, cluster, command, container, name, tags, applyConfigSettings) {
    list(tags = tags, applyConfigSettings = applyConfigSettings)
  }
  local_mocked_bindings(
    isJob = function() FALSE,
    verifyAvailable = function(...) invisible(TRUE),
    hasFun = function(...) TRUE,
    findFun = function(...) submit
  )

  job <- launcherSubmitR("test.R")
  expect_identical(job$tags, "rstudio-r-script-job:test.R")
  expect_true(job$applyConfigSettings)
})
