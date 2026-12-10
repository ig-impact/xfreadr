test_that("raises no error when sheet exists", {
  expect_no_error(check_sheet_name(
    "survey",
    c("survey", "choices")
  ))
})

test_that("raises error when sheet does not exist", {
  expect_error(check_sheet_name("survey", c("choices")))
})
