import { useRef, useState } from "react";
import { useNavigate } from "react-router-dom";
import { AmplifyAuthority } from "../../components/AmplifyAuthority";
import { AlertMessage } from "../../components/AlertMessage";
import { Navi } from "../../components/Navi";
import { Routings } from "../../configs/Routings";
import { Dialog } from "../../components/Dialog";

export const CreateUser = () => {
    const navigator = useNavigate();

    const [ email, setEmail ] = useState<string>();
    const [ username, setUsername ] = useState<string>();
    const [ password, setPassword ] = useState<string>();

    const verificationInput = useRef<HTMLInputElement>(null);
    const verificationLoadref = useRef<HTMLDivElement>(null);

    const onsubmit = async () => {

        const res = await AmplifyAuthority.signUp(email!, username!, password!);

        AlertMessage.allClose();
        if (!res) return AlertMessage.open("アカウント作成に失敗しました");

        const onVerificationCodeChange = async (ev: React.ChangeEvent<HTMLInputElement>) => {
            const value = ev.target.value;
            if (value.length !== 6) return;
            // 6桁になったらMFA認証処理

            verificationLoadref.current!.style.display = "block";

            const res = await AmplifyAuthority.confirmSignUp(username!, value);

            AlertMessage.allClose();
            if (!res) {
                verificationLoadref.current!.style.display = "none";
                ev.target.value = "";
                AlertMessage.open("Authentication failed. Try again.");
                return;
            }

            const res2 = await AmplifyAuthority.login(username!, password!);
            console.log(res2);

            Dialog.allClose();

            // MFA設定画面へ
            Navi.go(Routings.settings.mfa.path);
        };

        const onVerificationResend = async () => {
            const res = await AmplifyAuthority.resendSignUpCode(username!);
            console.log(res);
        };

        Dialog.open({
            title: "Enter the authentication code",
            className: [ "align-center"],
            message: (
                <>
                <p>A verification code has <br />
                been sent to your email address.<br />
                Enter the verification code below.</p>
                <input type="text" 
                    placeholder="******"
                    onChange={onVerificationCodeChange}
                    maxLength={6}
                    ref={verificationInput}
                    style={{
                        fontSize: 20,
                        height: 50,
                        letterSpacing: 8,
                        textAlign: "center"
                    }} />
                <br />
                <a onClick={onVerificationResend} style={{ fontSize: 13, marginTop: 5 }}>Resend authentication code.</a>
                <div ref={verificationLoadref} style={{display:"none"}}>
                    <div style={{ padding: 15 }}><br />Authenticating....<div className="loadicon" /></div>
                </div>
                </>
            ),
        });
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
                                <input type="text" autoComplete="off" onChange={(e)=>{ setEmail(e.target.value); }} />
                            </td>
                        </tr>
                        <tr>
                            <th>UserId</th>
                            <td>
                                <input type="text" autoComplete="off" onChange={(e)=>{ setUsername(e.target.value); }} />
                            </td>
                        </tr>
                        <tr>
                            <th>New Password</th>
                            <td>
                                <input type="password" autoComplete="new-password" onChange={(e)=>{ setPassword(e.target.value); }} />
                            </td>
                        </tr>
                    </tbody>
                </table>
                <hr />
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