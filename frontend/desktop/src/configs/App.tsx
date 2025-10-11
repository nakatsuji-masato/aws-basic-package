import { App, RouteType } from "../components/App";
import { Dialog } from "../components/Dialog";
import { Interval } from "../components/Interval";
import { Timeout } from "../components/Timeout";
import { NotFound } from "../pages/NotFound";
import { Routings } from "./Routings";

App({

    /** RouteType */
    routeType: RouteType.Hash,

    /** routings */
    routings: Routings,

    notFoundPage: NotFound,

    backgrounds: [
        ()=>{
            console.log("Background Functions...");
        },
    ],

    /** Cognito Setting */
    cognito: {
        userPoolId: "ap-northeast-1_pTGXyhXph",
        userPoolClientId: "240vo0l28hn45dhlb1m49p261p",
        identityPoolId: "ap-northeast-1:4f61b092-e1f4-4938-90b8-755ad48f79bd",
        mandatorySignIn: false, 
        apis: [
            { domain: "https://api.nktj2025.xyz" }
        ],
    },

    S3: {
        bucket: "xxxxx-storage-test",
        region: "ap-northeast-1"
    },
});