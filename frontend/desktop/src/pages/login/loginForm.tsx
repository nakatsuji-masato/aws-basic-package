import { useEffect, useState } from "react";
import { AmplifyAuthority } from "../../components/AmplifyAuthority";
import { Link, useNavigate } from "react-router-dom";
import { Routings } from "../../configs/Routings";
import { AlertMessage } from "../../components/AlertMessage";

export const LoginForm = () => {
    const navigator = useNavigate();

    const [ load, setLoad ] = useState<boolean>(false);
    const [username, setUsername] = useState<string>("");
    const [password, setPassword] = useState<string>("");

    useEffect(() => {
        (async ()=>{
            // すでにログイン済みの場合は前画面に戻る
            const exists = await AmplifyAuthority.check();
            if(exists) navigator(-1);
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
                navigator(Routings.login.passwordNewChange.path);
                return;
            }
        }

        navigator(Routings.home.path);
    };

    return (
        <div className="login_form">
            <div className="form">
                <h2>AWS Sample Login</h2>
                <p>UserId</p>
                <input type="text" name="username" autoComplete="username" onChange={(e)=>{ setUsername(e.target.value); }} />
                <br />
                <br />
                <p>Password</p>
                <input type="password" name="password" autoComplete="current-password" onChange={(e)=>{ setPassword(e.target.value); }} />
                <br />
                <br />
                <div className="align-center">
                    <button onClick={onSubmit}>Login</button>
                    {load && <span className="loadicon"></span>}
                </div>
                <br />
                <div className="align-center">
                    <Link to={Routings.login.createUser.path}>新しいアカウントを作成</Link>
                </div>
            </div>
        </div>
    );
};