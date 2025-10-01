import { App, RouteType } from "../components/App";
import { Header } from "../ui/header";
import { Routings } from "./Routings";

App({
    routeType: RouteType.Hash,

    routings: Routings,

    binds: [
        Header,
    ],
});