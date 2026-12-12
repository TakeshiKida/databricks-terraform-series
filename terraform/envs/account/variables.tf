variable "databricks_account_id" {
  description = "Databricks のアカウント ID（UUID）"
  type        = string
}

variable "workspace_url" {
  description = "ワークスペースの URL（例：https://dbc-xxxxxxxx-xxxx.cloud.databricks.com）"
  type        = string
}

variable "github_subject" {
  description = "フェデレーションポリシーの subject（例：repo:my-org@123456/my-repo@456789:environment:prod）"
  type        = string
}
