import { JSX } from "react";

export interface IRoutings {
    [name: string] : RouteBase | IRoutings,
}

export interface CognitoInfo {

    /** User Pool ID */
    userPoolId: string,

    /** User Pool Client ID */
    userPoolClientId: string,

    /** Identity Pool ID */
    identityPoolId: string

    /** Mandatory SignIn */
    mandatorySignIn: boolean,

    /** Request API List */
    apis?: Array<{

        /** Request API Domain */
        domain: string,

        /** Token Identity Source
         * (default "Authorization")
         */
        tokenIdentitySource?: string,
    }>,
}

export interface S3 {

    bucket: string,

    region: string,
}

export enum RouteType {
    Hash,
    Browser,
}

export interface IApp {

    routeType: RouteType,

    routings: IRoutings,

    notFoundPage?: () => JSX.Element,

    backgrounds?: Array< () => void >,

    binds?: Array<() => JSX.Element>,

    /** Cognito Authorication Settings. */
    cognito?: CognitoInfo,

    /** S3 Access Settings */
    S3: S3,
}

export let AppConfig : IApp;

export const App = (appConfig: IApp) => {
    AppConfig = appConfig;
};

export class RouteBase {

    public _path : string | undefined;

    public _element : (()=>JSX.Element) | undefined;

    public constructor(path: string, element: ()=>JSX.Element) {
        this._path = path;
        this._element = element;
    }

    public get path() : string {
        return this._path!;
    }

    public get element() : ()=>JSX.Element {
        return this._element!;
    }
}

export const Rtn = (path: string, element: ()=>JSX.Element) => {
    return new RouteBase(path, element);
};