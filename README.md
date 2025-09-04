# Terraform基本構成パッケージ

Terraformを使ったインフラのコード化のひな型サンプルと  
Lambda関数のビルドを合わせたモデル

## 使い方

Lambda関数は``/lambda``ディレクトリに任意で必要なものを設置   
必ず``npm i ``を実行してビルド時に必要な依存パッケージをインストールする

``/iac``に必要なTerraform(HCI)のインフラ環境のコード化したファイルを設置  
(``/iac/environments/default``の中身を更新する)

デフォルトで開発環境用のenvironmentにワークスペースとしてdevを設置  
blue green deploymentに対応する場合はこれを``cat``、``dog``などを追加する

以下コマンドを実行でデプロイされる

```bash
$ cd ./iac
$ npm run dev init
$ npm run dev plan
$ npm run dev apply
```

## AWSアカウントについて

profileで``nktj``を指定しているため、AWSのプロファイルが事前に設定されていない場合はエラーとなるので  
AWS CLIのコマンドでプロファイルを作成すること。(同時にプロファイル名も変更してもかまわない)

新規でプロファイルを作成するには下記AWS CLIコマンドを使う

```
aws configure --profile <new_proflie>
```