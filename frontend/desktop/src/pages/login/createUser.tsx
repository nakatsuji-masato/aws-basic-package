import { useState } from "react";
import { useNavigate } from "react-router-dom";
import { AmplifyAuthority } from "../../components/AmplifyAuthority";
import { AlertMessage } from "../../components/AlertMessage";
import { ShortMessage } from "../../components/ShortMessage";
import { Navi } from "../../components/Navi";
import { Routings } from "../../configs/Routings";

export const CreateUser = () => {
    const navigator = useNavigate();

    const [ email, setEmail ] = useState<string>();
    const [ username, setUsername ] = useState<string>();
    const [ password, setPassword ] = useState<string>();

    const onsubmit = async () => {

        /*
        const res = await AmplifyAuthority.signUp(email!, username!, password!);

        if (!res) return AlertMessage.open("アカウント作成に失敗しました");

        ShortMessage.open("一応成功?");
        */

        // MFA認証設定へ
        Navi.go(Routings.login.mfa.path);
    };

    return (
        <>
        <div className="login_form">
            <div className="form">
                <h2>Create User</h2>
                <table className="dd">
                    <tbody>
                        <tr>
                            <th>Email</th>
                            <td>
                                <input type="text" onChange={(e)=>{ setEmail(e.target.value); }} />
                            </td>
                        </tr>
                        <tr>
                            <th>New UserID</th>
                            <td>
                                <input type="text" onChange={(e)=>{ setUsername(e.target.value); }} />
                            </td>
                        </tr>
                        <tr>
                            <th>New Password</th>
                            <td>
                                <input type="password" onChange={(e)=>{ setPassword(e.target.value); }} />
                            </td>
                        </tr>
                    </tbody>
                </table>
                <br />
                <div className="align-center">
                    <button onClick={onsubmit}>Create Account</button>
                </div>
                <br />
                <a onClick={()=>{ navigator(-1) }}>Back</a>
            </div>

        </div>
        </>
    );
};