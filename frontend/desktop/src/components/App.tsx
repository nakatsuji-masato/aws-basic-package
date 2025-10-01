import { JSX } from "react";

export interface IRoutings {
    [name: string] : IRouting
}

export interface IRouting {
    path: string,
    element: ()=>JSX.Element,
}

export enum RouteType {
    Hash,
    Browser,
}

export interface IApp {

    routeType: RouteType,

    routings: IRoutings,

    backgrounds?: Array< () => void >,

    binds?: Array<() => JSX.Element>,
}

export let AppConfig : IApp;

export const App = (appConfig: IApp) => {
    AppConfig = appConfig;
};