# IaC(Terraform)の基本フォーマット

Infrastracture As Code (IaC)用のディレクトリ  
Terraformを使ってAWSのインフラ部分を管理する

## Terraformのインストール・準備

まず環境準備としてTerraformがインストールされていなければそれをインストール  
[TerraformはこちらからDL](https://developer.hashicorp.com/terraform/install)

terraformコマンドを通すために環境変数を設定  
Terraform自体を知らない場合はAI&googleて調べる

後はコンソールを開いてiacディレクトリにカレントディレクトリを移動後、  
初期化処理のコマンドなどを実行する。  
[主なコマンド一覧を参照](#主なコマンド一覧)

## 注意点

Terraformでインフラを管理したら、AWSコンソール画面からのインフラ(サービス)の設定変更などは絶対にNG  
もしAWSコンソールから変更すると整合性が取れなくなってかえってややこしくなる  

仮にやってしまったとしたら``terraform import``コマンドで変更分を取り込むことはできるが  
かなり厄介な事になるので避ける事

## ディレクトリ構成

```
iac
 |---- environments
 |   |---- default          各ワークスペース共通の実施コード領域
 |   |---- begin            beginワークスペース領域
 |   |---- dev              devワークスペース領域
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

### 新しいAWSアカウントへの反映準備

新規のAWSアカウント(プロファイル)にデプロイをする場合は、  
まず最初にbeginワークスペースからデプロイを実行する

```bash
$ npm run iac-begin init
$ npm run iac-begin plan
$ npm run iac-begin apply
```

これをしないと、tfstateの共有用S3バケットやRoute53ゾーンの設定が行われない  

別のワークスペースに分離されているのは  
- 前者はTerraform管理用のソース一式をS3バケットで共有することで他端末でもインフラ管理ができるようにするため  
そもそも共有用S3バケットがないとdevワークスペースでのplay/apply自体ができない
- 後者はゾーン設定後にAWS外のドメイン管理サービス(お名前.com)等でネームサーバーの手動変更設定が必要な為  
ネームサーバーはapply実施完了後に表示される4つをそれぞれ設定する

beginのapplyは基本1回のみでOK

### Lambda関数のビルド

Lambda関数のコード(TypeScriptファイル)を更新した場合は下記を実行  
ビルド完了後にデプロイを実施する

```bash
$ npm run lambda_build
```

* すべてのLambda関数に対してビルドが実施され、　　
デプロイ時はすべてのLambda関数が更新されるので  
他の作業者がLambda関数を変更している場合は注意

### 初期化処理

初回またはtfファイルを変更した場合はこれを実施

```
npm run iac-dev init
```

### planの実行

実行時はLambda関数のビルドも同時に実施される

```
npm run iac-dev plan
```

### デプロイ実行

```
npm run iac-dev apply
```

- 事前にlambda_buildコマンドを通して、Lambda関数のアーカイブファイルが作成されていること  
(lambda/archivesディレクトリにzipファイルが作成されている)
- Lambda関数はTerraformのコードではなく関数のコード(TyepScript)を変更した場合は、  
必ず都度lambda_buildコマンドの実施が必要

### state操作

```
npm run iac-dev state
```

stateファイル内のリソース名の確認は下記

```
npm run iac-dev state list
```

指定リソースを削除する場合は下記

```
npm run iac-dev state rm <resource_name>
```

