# Example form downloaded from ONA
# https://help.ona.io/knowledge-base/are-there-xlsforms-to-use-as-a-starting-point-for-form-authoring/
# Baseline Household: https://docs.google.com/spreadsheets/d/1wrQKP-yeGMb9mdMfdBuSVUMLcQVlVNMc/edit?gid=740867653#gid=740867653

xlsform_path <- system.file(
  "extdata/baseline_household_survey.xlsx",
  package = "xfreadr"
)

usethis::use_data(DATASET, overwrite = TRUE)
