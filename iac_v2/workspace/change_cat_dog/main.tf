/*
* ----------------------------------------------
* cat, dogアクティブ切替用WS
* Terraform Environment = change_cat_dog
* Author: Masato Nakatsuji
* ----------------------------------------------
*/

/**
cat, dogのアクティブを切替用のコードをここに配置する

例えば現時点で dog がアクティブとなっている場合は
以下を実施

1. APIのドメインを切り替え
    cat のAPI => sample.com に変更
    dog のAPI => sub.sample.com に変更
2. CloudFrontのドメインを切り替え
    cat のCloudFront => sample.com に変更
    dog のCloudFront => sub.sample.com に変更
3. SecretManager の値を変更してアクティブを変更 (dog -> cat)

*/