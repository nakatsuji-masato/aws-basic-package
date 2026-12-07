/*
* ----------------------------------------------
* cat, dogアクティブ切替用WS
* Terraform Environment = change_cat_dog
* Author: Masato Nakatsuji
* ----------------------------------------------
*/

// 現時点で dog がアクティブとなっている場合は
//
// 1. APIのドメインを切り替え
//      cat のAPI => sample.com に変更
//      dog のAPI => sub.sample.com に変更
// 2. CloudFrontのドメインを切り替え
//      cat のCloudFront => sample.com に変更
//      dog のCloudFront => sub.sample.com に変更
// 3. SecretManager の値を変更してアクティブを変更 (dog -> cat)
//
// 等の作業が要る