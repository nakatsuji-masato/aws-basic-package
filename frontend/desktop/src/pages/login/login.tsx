import { useEffect, useState } from "react";
import { AmplifyAuthority } from "../../components/AmplifyAuthority";
import { Link } from "react-router-dom";
import { Routings } from "../../configs/Routings";
import { AlertMessage } from "../../components/AlertMessage";
import { Navi } from "../../components/Navi";

export const Login = () => {

    const [ load, setLoad ] = useState<boolean>(false);
    const [username, setUsername] = useState<string>("");
    const [password, setPassword] = useState<string>("");

    useEffect(() => {
        (async ()=>{
            // すでにログイン済みの場合は前画面に戻る
            const exists = await AmplifyAuthority.check();
            if(exists) Navi.back();
        })();
    }, [])

    const onSubmit = async () => {

        setLoad(true);

        const res = await AmplifyAuthority.login(username, password);

        if (!res) {
            AlertMessage.open("ログインに失敗しました");
            setLoad(false);
            return;
        }
        
        setLoad(false);        
        AlertMessage.allClose();

        if (!res.isSignedIn) {
            console.log(res);
            if (res.nextStep.signInStep === "CONFIRM_SIGN_IN_WITH_NEW_PASSWORD_REQUIRED"){
                // パスワード再設定が必要な場合
                Navi.go(Routings.login.passwordNewChange.path);
                return;
            }
        }
        else {
            // MFA認証が必要かどうかの確認
            if (
                res.nextStep.signInStep === "CONFIRM_SIGN_IN_WITH_TOTP_CODE" ||
                res.nextStep.signInStep === "CONFIRM_SIGN_IN_WITH_SMS_CODE"
            ) {
                console.log("Require MFA Code");
                // MFA認証が必要であればMFAコード入力画面を移動
                Navi.go(Routings.login.mfaCode.path);
                return;
            }
        }

        Navi.go(Routings.home.path);
    };

    return (
        <div className="login_form">
            <div className="form">
                <h2>AWS Sample Login</h2>
                <table className="dd">
                    <tbody>
                        <tr>
                            <th>UserID</th>
                            <td>
                                <input type="text" onChange={(e)=>{ setUsername(e.target.value); }} />
                            </td>
                        </tr>
                        <tr>
                            <th>Password</th>
                            <td>
                                <input type="password" name="password" autoComplete="current-password" onChange={(e)=>{ setPassword(e.target.value); }} />
                            </td>
                        </tr>
                    </tbody>
                </table>
                <br />
                <div className="align-center">
                    <button onClick={onSubmit}>Login</button>
                    {load && 
                        <>
                            <br />
                            <div className="loadicon" />
                        </> 
                    }
                </div>
                <br />
                <div className="align-center">
                    <Link to={Routings.login.createUser.path}>Create a new account</Link>
                </div>
            </div>
        </div>
    );
};