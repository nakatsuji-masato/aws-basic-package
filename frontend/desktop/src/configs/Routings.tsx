import { Rtn } from "../components/App";
import { ApiView } from "../pages/api";
import { CreateUser } from "../pages/login/createUser";
import { Home } from "../pages/home";
import { Login } from "../pages/login/login";
import { LoginPasswordNewChange } from "../pages/login/passwordNewChange";
import { S3View } from "../pages/s3";
import { SesSns } from "../pages/sesSns";
import { DynamoDBView } from "../pages/dynamoDb";
import { Page2 } from "../pages/Page2";
import { Mfa } from "../pages/mfa";
import { MfaCode } from "../pages/login/mfa_code";

export const Routings = {

    /** TOPページ */
    home: Rtn("/", Home),

    page2: Rtn("/page1/:id?", Page2),

    login: {

        /** ログイン画面 */
        form: Rtn("/login", Login),

        mfaCode: Rtn("/login/mfa_code", MfaCode),

        /** パスワード再設定 */
        passwordNewChange: Rtn("/login/passwordNewChange", LoginPasswordNewChange),

        /** アカウント作成 */    
        createUser: Rtn("/login/createuser", CreateUser),

    },

    settings: {

        /** MFA設定 */
        mfa: Rtn("/login/mfa", Mfa),

    },

    /** API操作画面 */
    api: Rtn("/api", ApiView),

    /** S3アップロード */
    s3: Rtn("/s3/?", S3View),

    /** DynamoDB */
    dynamoDb: Rtn("/dynamo_db", DynamoDBView),

    /** SES送信 */
    ses_sns: Rtn("/ses_sns", SesSns),

    aaaa: {
        bbbbb: Rtn("/aaaa/bbbbb", SesSns),
    }
};