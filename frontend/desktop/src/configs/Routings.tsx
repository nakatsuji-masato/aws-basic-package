import { ApiView } from "../pages/api";
import { Home } from "../pages/home";
import { Login } from "../pages/login";
import { LoginPasswordNewChange } from "../pages/loginPasswordNewChange";
import { S3View } from "../pages/s3";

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

    /** API操作画面 */
    api: {
        path: "/api",
        element: ApiView,
    },

    /** S3アップロード */
    s3: {
        path: "/s3",
        element: S3View,
    }
};