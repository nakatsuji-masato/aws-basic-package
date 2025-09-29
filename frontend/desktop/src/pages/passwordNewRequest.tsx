import { useState } from "react";
import { Authority } from "../components/Authority";
import { StaticData } from "../components/StaticData";
import { useNavigate } from "react-router-dom";
import { Routings } from "../components/Routings";

export const PasswordNewRequest = () => {
    const navigator = useNavigate();

    const [newPassword, setNewPassword] = useState<string>();

    const onSubmit = async () => {

        console.log(newPassword);

        const res = await Authority.newPassword(newPassword!);

        if (!res) {
            StaticData.alert.set("パスワード再設定に失敗しました");
            return;
        }

        StaticData.alert.set(false);

        navigator(Routings.home.path);
    };

    return (
        <div className="login_form">
            <div className="form">
            <h2>パスワード再発行</h2>
            <p>新しいパスワードを設定してください</p>
            <input type="password" onChange={(e)=>{ setNewPassword(e.target.value); }} />
            <br /><br />
            <button onClick={onSubmit}>再設定する</button>
            </div>
        </div>

    )

};