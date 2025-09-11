# IaC(Terraform)の基本フォーマット

## ディレクトリ構成

```
iac
 |---- environments
 |   |---- default          各ワークスペース共通モジュール
 |   |---- dev              devワークスペース
 |
 |---- modules              各サービスごとの共通モジュール用
     |---- lambda           共通モジュール　Lambda関数用
     |---- restApi          共通モジュール　APIGateway用(Rest API)
     |---- s3               共通モジュール　S3用
     |---- dynamodb         共通モジュール　DynamoDB用
     ...
```

* modulesの中身は設定するサービスのモジュールが未定義の場合やバグなどがあった場合に追加更新  
* environmentsには開発津環境用としてdevのみを用意している。  
  今後blue green deploymentでワークスペースを確保したい場合はここに追加

## 主なコマンド一覧

### 初期化処理

初回またはtfファイルを変更した場合はこれを実施

```
npm run <workspace_name> init
```

### planの実行

実行時はLambda関数のビルドも同時に実施される

```
npm run <workspace_name> plan
```

### デプロイ実行

```
npm run <workspace_name> apply
```

### state操作

```
npm run <workspace_name> state
```

stateファイル内のリソース名の確認は下記

```
npm run <workspace_name> state list
```

指定リソースを削除する場合は下記

```
npm run <workspace_name> state rm <resource_name>
```

