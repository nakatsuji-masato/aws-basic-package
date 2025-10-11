import { useEffect, useState } from "react";
import { QRCodeSVG } from 'qrcode.react';
import { Routings } from "../../configs/Routings";
import { Link } from "react-router-dom";
import { Navi } from "../../components/Navi";
import { AmplifyAuthority, MfaType } from "../../components/AmplifyAuthority";
import { ShortMessage } from "../../components/ShortMessage";
import { AlertMessage } from "../../components/AlertMessage";

export const Mfa = () => {

    const [ mfaType, setMfaType] = useState<MfaType>(MfaType.None);
    const [ phoneContury, setPhoneContury] = useState<string>("81");
    const [ phoneNumber, setPhoneNumber] = useState<string>();

    const [ totp, setTotp ] = useState<{ secret: string, url: any }>();

    useEffect(()=>{
        (async ()=>{
            const check = await AmplifyAuthority.check();
            if (!check) return Navi.go(Routings.login.form.path);

            const totp = await AmplifyAuthority.getTOTP("AWSTESTAPP");
            setTotp(totp);

        })();

    }, [])

    const onSubmit = async () => {

        if (mfaType === MfaType.SMS) {
            // SMSの場合は電話番号をattributeにセット
            console.log(`+${phoneContury}${phoneNumber}`);
            const res0 = await AmplifyAuthority.updateAttributes({
                phone_number: `+${phoneContury}${phoneNumber}`,
            });

            if (!res0) {
                AlertMessage.open("SMS電話番号設定エラー"); 
                return;
            }
        }

        const res = await AmplifyAuthority.setMfa(mfaType);

        AlertMessage.allClose();
        if (!res) {
            AlertMessage.open("MFA configuration error");   
            return;
        }

        ShortMessage.open("MFA configuration complete.");

        Navi.go(Routings.home.path);
    };

    const onTotpInputChange = async (ev: React.ChangeEvent<HTMLInputElement>) => {
        const value = ev.target.value;
        if (value.length !== 6) return;
        await AmplifyAuthority.verifyTotpSetup(value);
    }

    return (
        <div className="login_form">
            <div className="form">
                <h2>MFA Authorication</h2>

                <p>Configure multi-factor authentication (MFA).</p>
                <br />

                <p>Select the MFA type</p>
                <select onChange={(e)=>{ setMfaType(Number(e.target.value)); }}>
                    <option value={MfaType.None}>None MFA</option>
                    <option value={MfaType.SMS}>SMS</option>
                    <option value={MfaType.TOTP}>TOTP (Google Authenticator)</option>
                </select>
                {
                    mfaType == MfaType.None &&
                    <>
                        <br />
                        <br />
                        <div className="caltion">
                            ! MFA authentication is not provided, <br />
                            increasing security risks.
                        </div>                    
                    </>
                }
                {
                    mfaType === MfaType.SMS &&
                    <>
                        <br />
                        <br />
                        <p>SmartPhone TEL</p>
                        <span style={{ width: 20, textAlign: "center", display: "inline-block" }}>+</span>
                        <input type="text" style={{ width: 50 }} defaultValue={81} onChange={(e)=>{ setPhoneContury(e.target.value); }} />
                        <input type="text" style={{ width: "calc(100% - 70px)" }} onChange={(e)=>{ setPhoneNumber(e.target.value); }}/>
                        <br />
                    </>
                }
                {
                    mfaType === MfaType.TOTP &&
                    <>
                        <br />
                        <p>
                            Install <a href="https://play.google.com/store/apps/details?id=com.google.android.apps.authenticator2&hl=ja" target="_blank">Google Authenticator</a> on your smartphone.<br />
                            Then scan the QR code below 
                        </p>
                        <br />
                        <div className="align-center">
                            <div style={{ display: "inline-block", padding: 10, background: "white"}}>
                                <QRCodeSVG value={totp?.url} />
                            </div>
                            {/*<p>SecretKey: {totp?.secret}</p> */}
                        </div>
                        <br />
                        <div>Enter the 6-digit code displayed on the app below.</div>
                        <input type="text" onChange={onTotpInputChange} />
                    </>
                }
                <br />
                <br />
                <div className="align-center">
                    <button onClick={onSubmit}>Setting MFA</button>
                    <span style={{ marginLeft:10 }}>
                        <Link to={Routings.home.path}>Skip</Link>
                    </span>
                </div>
            </div>
        </div>
    );
};