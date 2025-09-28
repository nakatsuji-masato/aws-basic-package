import { useState } from "react";
import { Authority } from "../lib/Authority";
import { Buffers } from "../lib/Buffers";
import { useNavigate } from "react-router-dom";


export const Login = () => {
    const navigator = useNavigate();

    const [username, setUsername] = useState<string>("");
    const [password, setPassword] = useState<string>("");

    const onSubmit = async () => {

        const res = await Authority.login(username, password);

        if (!res) {
            Buffers.ShowMessage("ログインに失敗しました");
            return;
        }

        if (!res.isSignedIn) {
            console.log(res);
            if (res.nextStep.signInStep === "CONFIRM_SIGN_IN_WITH_NEW_PASSWORD_REQUIRED"){
                // パスワード再設定が必要な場合
                navigator("/passwordNewRequest");
                return;
            }
        }

        Buffers.authCheck = await Authority.check();
        navigator("/");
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