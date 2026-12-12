# databricks-terraform-series

Qiita の連載「Databricks×Terraform（AWS編）」のサンプルコードです。

## ブランチの見方

連載の回ごとにブランチを分けています。各ブランチには、その回までのコードが入っています。

| 回 | テーマ | ブランチ |
|---|---|---|
| 第1回 | 全体設計と最初の一歩 | [`01-design`](../../tree/01-design) |
| 第2回 | ワークスペース基盤を作る | 準備中 |
| 第3回 | ID と Unity Catalog の権限管理 | 準備中 |
| 第4回 | コンピュートとコストのガバナンス | 準備中 |
| 第5回 | CI/CD と運用 | 準備中 |

`main` ブランチにはこの README だけを置いています。

## このブランチ（第1回）の内容

```text
terraform/
└── envs/
    └── account/                      # アカウント共通
        ├── providers.tf              # アカウントレベルとワークスペースレベルの2つのプロバイダー
        ├── backend.tf                # state の置き場所（S3）
        ├── variables.tf
        ├── groups.tf                 # 最初の一歩：グループを1つ作る
        ├── federation_policy.tf      # 2つ目以降のサービスプリンシパルとフェデレーションポリシー
        └── terraform.tfvars.example
```

## 使い方

1. `backend.tf` の `bucket` を自分のバケット名に置き換える
2. `terraform.tfvars.example` を `terraform.tfvars` にコピーして、値を置き換える
3. アカウントにログインして plan する

```bash
databricks auth login --host https://accounts.cloud.databricks.com --account-id <ACCOUNT_ID> --profile account
export DATABRICKS_CONFIG_PROFILE=account

cd terraform/envs/account
terraform init
terraform plan
```

## 注意

- アカウント ID、ワークスペースの URL、バケット名などはすべてダミーです。自分の環境の値に置き換えてください。
- `terraform.tfvars` と state ファイルはコミットしないでください（`.gitignore` で除外しています）。

## ライセンス

[MIT License](LICENSE) です。自由に使ってください。
