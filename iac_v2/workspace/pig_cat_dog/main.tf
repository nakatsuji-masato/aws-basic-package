/*
* ----------------------------------------------
* pig, cat, dog共用リソース管理用
* Terraform Environment = pig_cat_dog
* Author: Masato Nakatsuji
* ----------------------------------------------
*/

/**
ここには各Environment(pig, cat, dog)ごとには設置しない共用リソースのコードを設置する。
例としては下記

1. Route53ホストゾーン
2. ACM証明書
3. Route53レコード (ACM証明書検証を開始)
4. CloudFrontディストリビュージョン
等......

*/
