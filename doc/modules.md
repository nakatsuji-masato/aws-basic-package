## Terraformのモジュールについて

Terraformのresourceコードで直に設定するリソースを設置すると  
複雑化する為、あらかじめ必要な機能についてはモジュールで用意してある   
よってそちらを使用する。

場所は``/lac/modules``ディレクトリに設置

例えばLambda関数を作成する場合は

```h
module "Lambda" {
    source = "../modules/lambda"
    prefix = "appname"
    environment = "dev"
    function_name = "func_a"
    filePath = "../../../lambda/archives"
}
```

上記の場合は関数名が``appname-dev-func_a``のLambdaが設定される  
filePathはLambdaのビルドバンドルファイル(zip)が設置されているディレクトリパスを指す