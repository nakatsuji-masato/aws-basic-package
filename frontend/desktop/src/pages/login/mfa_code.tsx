import { useEffect, useRef, useState } from "react";
import { AmplifyAuthority } from "../../components/AmplifyAuthority";
import { Navi } from "../../components/Navi";
import { Routings } from "../../configs/Routings";
import { AlertMessage } from "../../components/AlertMessage";

export const MfaCode = () => {
    
    const [ load, setLoad ] = useState<boolean>(false);
    const [ mode, setMode ] = useState<string | null>();

    const input = useRef<HTMLInputElement>(null);

    const onChange = async (ev: React.ChangeEvent<HTMLInputElement>) => {
        const value = ev.target.value;
        if (value.length !== 6) return;
        // 6桁になったらMFA認証処理

        setLoad(true);

        const res = await AmplifyAuthority.confirmSignIn(value);
        console.log(res);

        if (!res) {
            setLoad(false);
            AlertMessage.open("認証コードが異なります");
            input.current!.value="";
            return;
        }

        Navi.go(Routings.home.path);
    };

    const onResend = () => {

        if (mode === "SMS") {
            // SMS
            console.log("resend SMS");
        }
        else if (mode === "EMAIL"){
            // EMAIL
            console.log("resend EMAIL");
        }
    }

    useEffect(()=>{

        (async ()=>{
            // ログインしていない場合はログイン画面へ
            const check = await AmplifyAuthority.check();
//            if (!check) return Navi.go(Routings.login.form.path);
            const mfa = await AmplifyAuthority.getMfa();
            setMode("TOTP");
            /*
            if (!mfa) {
                setMode(null);
            }
            else {
                setMode(mfa?.preferred); 
            }
            */
        })();

    }, []);

    return (
        <div className="login_form">
            <div className="form">
                <h2>MFA Code Input.</h2>
                <div className="align-center">
                    {
                        !mode ?
                        <p>Your account does not have MFA authentication enabled.</p>
                        :
                        <>
                            { mode === "SMS" &&
                                <p>Enter the authentication code sent via SMS.</p>
                            }
                            {
                                mode === "TOTP" && 
                                <p>Launch the 'Google Authenticator' app <br />
                                and enter the authentication code displayed.</p>
                            }
                            {
                                mode === "EMAIL" &&
                                <p>Enter the verification code sent to you by email.</p>
                            }
                            <br />
                            <input type="text" 
                            placeholder="******"
                            onChange={onChange}
                            disabled={load ? true : false}
                            maxLength={6}
                            ref={input}
                            style={{
                                fontSize: 20,
                                height: 50,
                                letterSpacing: 8,
                                textAlign: "center"
                            }} />
                            {
                                (mode === "SMS" || mode === "EMAIL") &&
                                <a onClick={onResend} style={{ fontSize: 13 }}>Resend authentication code</a>
                            }
                            {load && <div style={{ padding: 15 }}><br />Authenticating....<div className="loadicon" /></div> }
                        </> 
                    }
                </div>
            </div>
        </div>
    );

};