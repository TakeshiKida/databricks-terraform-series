# 最初の一歩：グループを1つ作る
resource "databricks_group" "data_engineers" {
  provider     = databricks.account
  display_name = "data-engineers"
}
