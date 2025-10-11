import { Amplify } from "aws-amplify";
import { updateMFAPreference, getCurrentUser, signIn, signOut, confirmSignIn, fetchAuthSession, signUp, fetchMFAPreference, confirmSignUp, resendSignUpCode, setUpTOTP, verifyTOTPSetup, updateUserAttribute } from "aws-amplify/auth";
import { AppConfig } from "./App";
import { uploadData, remove, list, getProperties } from "aws-amplify/storage";

export enum MfaType {
    None,
    SMS,
    TOTP,
}

export class AmplifyAuthority {

    public static init() {

        if (!AppConfig.cognito) {
            console.error("[AppConfigError]","'App' does not have 'Cognito' configuration.");
            return;
        }

        Amplify.configure({
            Auth: {
                Cognito: AppConfig.cognito!,
            },
            Storage: {
                S3: AppConfig.S3,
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

    public static async confirmSignIn(code: string) {
        try {
            const res = await confirmSignIn({
                challengeResponse: code,
            });
            return res;
        } catch (error){
            console.error(error);
            return false;
        }
    }

    public static async getMfa() {
        try {
            const res = await fetchMFAPreference();
            return res;
        } catch (error) {
            return null;            
        }
    }

    public static async signUp(email: string, username: string, password: string, phone_number?: string) {
        try {
            const result = await signUp({
                username,
                password,
                options: {
                    userAttributes:{
                        email,
                    },
                    autoSignIn: true,
                },
            });
            console.log('Sign up success:', result);
            return result;
        } catch (error) {
            console.error('Sign up error:', error);
            return;
        }
    }

    public static async confirmSignUp(username: string, code: string) {
        try {
            const result = await confirmSignUp({
                username,
                confirmationCode: code,
            });
            console.log('Confirm Sign up success:', result);
            return true;
        } catch (error) {
            console.error('Confirm Sign up error:', error);
            return false;
        }
    }

    public static async resendSignUpCode(username: string) {
        try {
            const res = await resendSignUpCode({
                username,
            });
            return res;
        } catch (error) {
            console.error('Resend Sign up Code error:', error);
        }
    }
/*
    public static async setupTOTP(username: string) {
        return await setUpTOTP().
    }
*/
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

    public static async getTOTP(appName: string) {
        const totp = await setUpTOTP();

        const secret = totp.sharedSecret;
        const url = totp.getSetupUri(appName);  

        return {
            secret,
            url
        };
    }

    public static async setMfa(type: MfaType) {
        try {
            if (type === MfaType.None) {
                await updateMFAPreference({
                    sms: "DISABLED",
                    totp: "DISABLED",
                });
            }
            else if (type === MfaType.SMS) {
                await updateMFAPreference({
                    sms: "PREFERRED"
                });
            }
            else if (type === MfaType.TOTP) {
                await updateMFAPreference({
                    totp: "PREFERRED",
                });
            }
            console.log("Set Mfa succes");
            return true;
        } catch (error) {
            console.error(error);
            return;
        }
    }

    public static async verifyTotpSetup (code: string) {
        try {
            await verifyTOTPSetup({ code })
        } catch (error) {
            return;
        }
    }

    public static async updateAttributes(values: {[name: string] : string}) {
        try {
            const c = Object.keys(values);
            for(let n = 0 ; n < c.length ; n++) {
                const name = c[n];
                const value = values[name];
                const res = await updateUserAttribute({
                    userAttribute: {
                        attributeKey: name,
                        value,
                    },
                });
                console.log(res);
            }
            return true;
        } catch (error) {
            console.error(error);
            return;
        }
    }

    public static async verifyCurrentUserAttribute(codeName: string) {
        try {

        } catch (error) {
            console.error(error);
            return;


        }
    }

    public static async api(path: string, option?: RequestInit, useApiIndex?: number) {
        try {
            if(useApiIndex === undefined) useApiIndex = 0;
            let apis = AppConfig.cognito?.apis![useApiIndex];

            // 現在のセッションからアクセストークンを取得
            const session = await fetchAuthSession();
            const accessToken = session.tokens?.idToken?.toString();

            if (!option) option = {};
            if (!option.method) option.method = "GET";
            if (!option.headers) option.headers = {};

            // @ts-ignore
            option.headers["Content-Type"] = "application/json";
            // @ts-ignore
            option.headers[apis.tokenIdentitySource ? apis?.tokenIdentitySource : "Authorization"] = "Bearer " + accessToken;

            const res_ = await fetch(
                apis!.domain + path,
                option,
            );

            const res = await res_.json();

            return res;
        } catch (error) {
            console.error(error);
        }
    }

    public static async s3GetList(path: string) {
        console.log(path);
        const res = await list({
            path: path,
        });

        for(let n = 0 ; n < res.items.length ; n++){
            const item = res.items[n];
            const property = await getProperties({
                path: item.path,
            });
            item.contentType = property.contentType;
        }
        console.log(res.items);
        return res.items;
    }

    public static async s3Upload(currentPath: string, file: File) {
        
        const res = await uploadData({
            path: currentPath + "/" + file.name,
            data: file,
        }).result;

        return res;
    }

    public static async s3Delete(path: string) {
        const res = await remove({ path });
        return res;        
    }

    public static async s3Mkdir(path: string) {
        
        const res = await uploadData({
            path: path,
            data: new Blob(['']),
            options: {
                contentType: 'application/x-directory',
            }
        })
        return res;
    }
}