import { JSX } from "react";

export interface IRoutings {
    [name: string] : IRouting,
}

export interface IRouting {
    path: string,
    element: ()=>JSX.Element,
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
}

export let AppConfig : IApp;

export const App = (appConfig: IApp) => {
    AppConfig = appConfig;
};