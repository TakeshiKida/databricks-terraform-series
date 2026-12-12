# state の置き場所。bucket は自分のバケット名に置き換える
terraform {
  backend "s3" {
    bucket       = "example-tfstate"
    key          = "databricks/account/terraform.tfstate"
    region       = "ap-northeast-1"
    use_lockfile = true
  }
}
