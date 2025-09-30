import { useState } from "react";
import { Authority } from "../components/Authority";
import { StaticData } from "../components/StaticData";
import { useNavigate } from "react-router-dom";
import { Routings } from "../components/Routings";
import { AlertMessage } from "../components/AlertMessage";

export const Login = () => {
    const navigator = useNavigate();

    const [username, setUsername] = useState<string>("");
    const [password, setPassword] = useState<string>("");

    const onSubmit = async () => {

        const res = await Authority.login(username, password);

        if (!res) {
            AlertMessage.open("ログインに失敗しました");
            return;
        }

        AlertMessage.close();

        if (!res.isSignedIn) {
            console.log(res);
            if (res.nextStep.signInStep === "CONFIRM_SIGN_IN_WITH_NEW_PASSWORD_REQUIRED"){
                // パスワード再設定が必要な場合
                navigator(Routings.PasswordNewRequest.path);
                return;
            }
        }

        // ログインデータをStaticsに保存
        StaticData.set("authData", await Authority.check());

        navigator(Routings.home.path);
    };

    return (
        <div className="login_form">
            <div className="form">
                <h2>Login</h2>
                <p>UserId</p>
                <input type="text" onChange={(e)=>{ setUsername(e.target.value); }} />
                <br />
                <p>Password</p>
                <input type="password" onChange={(e)=>{ setPassword(e.target.value); }} />
                <br />
                <br />
                <button onClick={onSubmit}>Login</button>
            </div>
        </div>
    );
};