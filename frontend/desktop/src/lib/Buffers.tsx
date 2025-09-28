import { AuthUser } from "aws-amplify/auth";
import { Dispatch, SetStateAction } from "react";

export class Buffers {

    private static _message_useState : [string | undefined, Dispatch<SetStateAction<string | undefined>>];
    
    public static setMessage(useState: [string | undefined, Dispatch<SetStateAction<string | undefined>>]) {
        this._message_useState = useState;
    }

    public static get message() : string {
        return this._message_useState[0]!;
    }

    public static ShowMessage(message: string) {
        this._message_useState[1](message);
    }

    private static _authCheck_useState : [AuthUser | false, Dispatch<SetStateAction<AuthUser | false>>];

    public static setAuthCheck(useState: [AuthUser | false, Dispatch<SetStateAction<AuthUser | false>>]) {
        this._authCheck_useState = useState;
    }

    public static get authCheck() : AuthUser | false {
        return this._authCheck_useState[0]!;
    }

    public static set authCheck(authUser: AuthUser | false) {
        this._authCheck_useState[1](authUser);
    }

}