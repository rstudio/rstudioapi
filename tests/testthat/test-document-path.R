test_that("documentPath() returns NULL for a document without a path (#336)", {
  local_edition(3)

  # RStudio reports a NULL path for documents that have not yet been saved,
  # and when no document is open
  local_mocked_bindings(
    callFun = function(fname, ...) NULL
  )

  expect_null(documentPath())
  expect_null(documentPath(id = "1712FF3E"))
})

test_that("documentPath() marks the path of a saved document as UTF-8 (#257)", {
  local_edition(3)

  # RStudio returns UTF-8 bytes without an encoding mark
  path <- "~/h\u00e9llo/test.R"
  Encoding(path) <- "unknown"

  local_mocked_bindings(
    callFun = function(fname, ...) path
  )

  result <- documentPath()
  expect_identical(Encoding(result), "UTF-8")
  expect_identical(result, "~/h\u00e9llo/test.R")
})
