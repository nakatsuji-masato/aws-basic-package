# インフラ構築 (IaC)

AWSのインフラ構築用のディレクトリ  
Terraform(HCL)で構成

## ディレクトリ構成

```
iac
 |- default                 <= 共通用tfファイル
     |- _.tf
     |- API.tf
     |- Cognito.tf
     |- DynamoDB.tf
     ...
 |- environment             <= ワークスペース別
    |- begin                <= begin (初期設定用)
    |- dev                  <= dev (開発環境用)
 |- modules                 <= 各モジュール用
```

* ワークスペースは初期設定のbegin以外にdevしか用意していないが、  
実際は本番環境用のワークスペースが必要  
(Blue-Greenデプロイメントをさせる場合は2系統分の本番環境用ワークスペースが必要)

## 使い方

初回の場合は1から実施するが、  
以降の場合は4と5のみを実施するだけでよい。

### 1. Terraformのインストール

まず環境準備としてTerraformがインストールされていなければそれをインストール  
[TerraformはこちらからDL](https://developer.hashicorp.com/terraform/install)

### 2. プロファイルの設定

profileで``nktj``を指定しているため、AWSのプロファイルが事前に設定されていない場合はエラーとなるので  
AWS CLIのコマンドでプロファイルを作成すること。(同時にプロファイル名も変更してもかまわない)

新規でプロファイルを作成するには下記AWS CLIコマンドを使う

```
aws configure --profile <new_proflie>
```

プロファイル名の変更が必要な場合はftファイル内のプロファイル名の変更を忘れずに

### 3. (初回のみ実施) beginワークスペースでのデプロイ実施

beginは主にtfstate管理用S3バケットの設置やRoute53ホストゾーンの作成等  
**Terraformによるリソース管理**を行わないものを入れてデプロイ実施する  
(特にtfstate管理用S3バケットは自身では作成できないのでこのような形で別途ワークスペースを設けている)

誰か一人が実施したらその後で実施は不要

```bash
$ npm run iac-begin init
$ npm run iac-begin plan
$ npm run iac-begin apply
```

Route53ホストゾーンは任意だが  
デプロイ完了後にネームサーバー情報が表示されるので  
それを各ドメイン管理設定にてネームサーバー設定をしておくこと  
(設定繁栄までに時間がかかるはず)

### 4. Terraformのftファイルのコードを変更

``/iac/environments/default``のtfファイルを開きまたは追加して  
必要があればコードを書き換える。

tfファイルのコードについては[別途記載](modules.md)

### 5. Lambdaのビルド

* Lambda関数コード(TypeScript)の更新が必要な場合に実施

Lambda関数は``/lambda``ディレクトリに任意で必要なものを設置   
必ず``npm i ``を実行してビルド時に必要な依存パッケージをインストールする

Lambdaのビルドは下記コマンドで実施  
(更新されたLambda関数分のzipファイルだけが更新される)

```bash
npm run lambda_build
```

以後Lambdaを変更した際はこのコマンドを実施してビルドをしないと  
Terraformデプロイ時に反映されない

### 6. Terraformのデプロイ

``/iac``に必要なTerraform(HCI)のインフラ環境のコード化したファイルを設置  
(基本的には``/iac/environments/default``の中身を更新)

デフォルトで開発環境用のenvironmentにワークスペースとしてdevを設置  
blue green deploymentに対応する場合はこれを``cat``、``dog``などを追加する

以下コマンドを実行でデプロイされる

```bash
$ npm run iac-dev init
$ npm run iac-dev plan
$ npm run iac-dev apply
```

あとはAWSコンソール画面にて指定したサービスのリソースが作成されているかを確認  
正しく作成されていればOK