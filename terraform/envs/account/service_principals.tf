# 2つ目以降のサービスプリンシパルとフェデレーションポリシーは Terraform で管理する
# （Terraform を実行するサービスプリンシパル自身は、最初の1回だけ手作業で作る）

resource "databricks_service_principal" "etl" {
  provider     = databricks.account
  display_name = "etl-deploy"
}

resource "databricks_service_principal_federation_policy" "etl_deploy" {
  provider             = databricks.account
  service_principal_id = databricks_service_principal.etl.id
  policy_id            = "github-prod"

  oidc_policy = {
    issuer    = "https://token.actions.githubusercontent.com"
    subject   = var.github_subject
    audiences = [var.databricks_account_id]
  }
}
