import { IRoutings } from "../components/App";
import { Home } from "../pages/home";
import { Login } from "../pages/login";
import { Page1 } from "../pages/page1";
import { PasswordNewRequest } from "../pages/passwordNewRequest";

export const Routings : IRoutings = {
    home: {
        path: "/",
        element: Home,
    },
    page1: {
        path: "/page1",
        element: Page1,
    },
    login: {
        path: "/login",
        element: Login,
    },
    PasswordNewRequest: {
        path: "/passwordNewRequest",
        element: PasswordNewRequest,
    },
};