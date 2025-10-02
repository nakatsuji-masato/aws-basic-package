import { ApiView } from "../pages/api";
import { CreateUser } from "../pages/createUser";
import { Home } from "../pages/home";
import { Login } from "../pages/login";
import { LoginPasswordNewChange } from "../pages/loginPasswordNewChange";
import { S3View } from "../pages/s3";
import { SesSns } from "../pages/sesSns";

export const Routings = {

    /** TOPページ */
    home: {
        path: "/",
        element: Home,
    },

    /** ログイン画面 */
    login: {
        path: "/login",
        element: Login,
    },

    /** パスワード再設定 */
    loginPasswordNewChange: {
        path: "/loginPasswordNewChange",
        element: LoginPasswordNewChange,
    },

    createUser: {
        path: "/createuser",
        element: CreateUser,
    },

    /** API操作画面 */
    api: {
        path: "/api",
        element: ApiView,
    },

    /** S3アップロード */
    s3: {
        path: "/s3",
        element: S3View,
    },

    /** SES送信 */
    ses_sns: {
        path: "/ses_sns",
        element: SesSns,
    },
};