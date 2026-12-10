#' read_xlsform
#'
#' @param path path to an existing xlsform file
#' @param survey_sheet 'survey' sheet name
#' @param choices_sheet 'choices' sheet name
#' @param settings_sheet 'settings' sheet name
#'
#' @return
#' @export
read_xlsform <- function(
  path,
  survey_sheet = "survey",
  choices_sheet = "choices",
  settings_sheet = "settings"
) {
  if (!fs::is_file(path)) {
    cli::cli_abort(
      c(
        "{.arg path} must be an existing xlsform file.",
        "x" = "Can't find file {.file {path}}."
      )
    )
  }

  sheets <- readxl::excel_sheets(path = path)
}


check_sheet_name <- function(
  sheet,
  sheets,
  arg = rlang::caller_arg(sheet),
  call = rlang::caller_env()
) {
  check_string(sheet, arg = arg, call = call)
  check_character(sheets, call = call)

  if (sheet %in% sheets) {
    return(invisible(sheet))
  }

  cli::cli_abort(
    c(
      "{.arg {arg}} must be the name of a sheet in the xlsform.",
      "x" = "Sheet {.val {sheet}} doesn't exist.",
      "i" = "Available sheets: {.val {sheets}}."
    ),
    call = call,
    class = "xfreadr_error_missing_sheet"
  )
}
