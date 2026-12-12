test_that("isAvailable() can warn when the availability check fails", {
  local_edition(3)
  local_mocked_bindings(
    isJob = function() TRUE,
    callRemote = function(call, frame) stop("no remote connection")
  )

  expect_error(isAvailable(child_ok = TRUE), "no remote connection")
  expect_warning(
    available <- isAvailable(child_ok = TRUE, warn_on_error = TRUE),
    "no remote connection"
  )
  expect_false(available)
})

test_that("isAvailable() forwards only remote availability arguments", {
  local_edition(3)
  local_mocked_bindings(
    isJob = function() TRUE,
    callRemote = function(call, frame) {
      args <- lapply(as.list(call)[-1L], eval, envir = frame)
      expect_identical(args, list(version_needed = "2026.01", child_ok = TRUE))
      TRUE
    }
  )

  expect_true(isAvailable("2026.01", TRUE, warn_on_error = FALSE))
  expect_true(isAvailable("2026.01", TRUE, warn_on_error = TRUE))
})

test_that("getMode() prefers the fast '.rs.isDesktop()' helper when available", {
  local_edition(3)

  rstudio <- new.env(parent = emptyenv())
  rstudio$.rs.isDesktop <- function() TRUE

  local_mocked_bindings(
    hasFun = function(...) FALSE,
    verifyAvailable = function(...) invisible(TRUE),
    toolsEnv = function() rstudio,
    versionInfo = function() stop("versionInfo() should not be called")
  )

  expect_identical(getMode(), "desktop")

  rstudio$.rs.isDesktop <- function() FALSE
  expect_identical(getMode(), "server")
})

test_that("getMode() falls back to versionInfo() when '.rs.isDesktop()' is unavailable (#326)", {
  local_edition(3)

  # an old RStudio that lacks the '.rs.isDesktop()' helper
  rstudio <- new.env(parent = emptyenv())

  local_mocked_bindings(
    hasFun = function(...) FALSE,
    verifyAvailable = function(...) invisible(TRUE),
    toolsEnv = function() rstudio,
    versionInfo = function() list(mode = "server")
  )

  expect_identical(getMode(), "server")
})
