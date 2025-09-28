import { Amplify } from "aws-amplify";
import { getCurrentUser, signIn, signOut, confirmSignIn } from "aws-amplify/auth";
import { Config } from "./Config";

export class Authority {

    public static init() {
        Amplify.configure({
            Auth: {
                Cognito: Config.Cognito,
            },
        });
    }

    public static async check(){

        try {
            const res = await getCurrentUser();
            return res;
        } catch (error) {
            return false;
        }
    }

    public static async login(username: string, password: string) {
        try {
            const res = await signIn({username, password});
            return res;
        } catch (error) {
            return false;
        }
    }

    public static async newPassword(password: string) {
        try {

            const res = await confirmSignIn({
                challengeResponse: password,
                options: {
                    ChallengeName: "NEW_PASSWORD_REQUIRED",
                },
            })

            return res;
        } catch (error) {
            console.error(error);
        }
    }

    public static async logout() {

        try {
            await signOut();
            return true;
        } catch (error) {
            return false;
        }
    }

}