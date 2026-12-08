# IaC V2 

前回の反省点として、``.ft``ファイルをあまりにも細分化して  
可読性が低下したのでそれを改善。

ディレクトリ構成も簡素化

また将来的な Blue Green Deployment への対応も視野に  
開発用も含めたワークスペース(pig, cat, dog)にも対応。

## それぞれのワークスペース

大まかなディレクトリ構成は下記

```
default
workspace
    L bootstrap
    L pig
    L cat
    L dog
    L pig_cat_dog
    L change_cat_dog
```

``default``はpig, cat, dogワークスペース共通用モジュール

``workspace``は各ワークスペース用。  
それぞれのサブディレクトリをワークスペースとみなして  
それぞれでterraform実行する。

|||
|:--|:--|
|bootstrap|初回動作用、初回は必ずこれをterraform実行する。<br>TerraformのStateファイル共有用S3バケットの設定が行われる。|
|pig|開発用ワークスペース。|
|cat|Blue Green Deployment (cat)|
|dog|Blue Green Deployment (dog)|
|pig_cat_dog|pig, cat、dogでの共用リソース管理用|
|change_cat_dog|catとdogのアクティブ切替用|

コードの追記・変更等はワークスペース内の``.tf``ファイル内では極力実施しないこと。  
``default``ディレクトリ以後でコード変更する。

## コマンドについて

pig, cat,dog等のそれぞれのワークスペースに ``npm run plan``と``npm run apply``コマンドを用意。  
planの場合は init + validate + pian を連続実行してくれる。

必ず``npm run plan``を実施して、エラーがない状態と変更差分を確認してから``npm run apply``を実施すること。

```
$ npm run plan
$ npm run apply
```

## 実施の順番

初回は下記順番でapplyを実行

```
bootstrap       <= Terraform.tfstateファイル共有S3設定用
    ↓
pig_cat_dog     <= 証明書・ドメイン等の初期設定用
    ↓
pig 
    ↓
cat
    ↓
dog
    ↓
change_cat_dog  <= cat/dog 切替
```

### bootstrap

bootstrapは初回のみ実施

### pig_cat_dog

pig_cat_dogはドメイン関連または証明書周りの変更  
またはワークスペースに依存しないインフラ構築が必要な場合等はコード変更 + applyする。

### pig (開発環境)

pig(開発環境)はそのままpigのみで単独なのでコード変更 + applyまで実行するだけでOK。  

### cat / dog (本番/検証環境)

pigを最新状態にapplyしでDEV環境上で動作確認後、    
今度はcatとdogのうち現時点でインアクティブ(=アクティブでない)のワークスペースをapplyする。  
(STG環境で再度動作確認)  

あとは切替日に change_cat_dog をapplyしてリリース完了。

## 補足

- プロファイルは各自で設定すること (これのプロファイル名は``debuneko``)
- bootstrap はStateファイルは実行されたローカル上に保存されるため、
  他のユーザーには共有されない。
  Stateデータ管理用S3バケットなどに変更がある場合は初回に実施したユーザーが行う。
- 開発はpigのみ、本番はcatとdogでそれぞれ次回リリース時に交互に更新する  
　リリース準備が整った後、change_cat_dogでアクティブ状態を切替えする。
  (Blue Green Deployment)
- pig, cat, dogそれぞれで同じリソース設定しなければならないものがある場合は  
  pig_cat_dogにコード記載  
  例としてはRoute53ホストゾーンやそれのACM証明書、およびRoute53レコード対応等
- Lambdaを追加する場合はTerraformのコード変更と、  
  事前にLambda関数のビルドバンドル化+Zip圧縮を実行してからapplyをする。  
  [Lambdaのビルド対応はこちらを参照](../lambda/readme.md)
