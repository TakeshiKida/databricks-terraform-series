terraform {
  required_providers {
    databricks = {
      source  = "databricks/databricks"
      version = "~> 1.144"
    }
  }
}

# アカウントレベル
provider "databricks" {
  alias      = "account"
  host       = "https://accounts.cloud.databricks.com"
  account_id = var.databricks_account_id
}

# ワークスペースレベル
provider "databricks" {
  alias = "workspace"
  host  = var.workspace_url
}
