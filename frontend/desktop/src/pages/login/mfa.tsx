import { useState } from "react";
import { QRCodeCanvas } from 'qrcode.react';

enum MfaType {
    None,
    SMS,
    TOTP,
}

export const Mfa = () => {

    const [ mfaType, setMfaType] = useState<MfaType>(MfaType.None);
    const [ phoneContury, setPhoneContury] = useState<number>(0);
    const [ phoneNumber, setPhoneNumber] = useState<number>(0);

    const onSubmit = () => {

        if (mfaType === MfaType.SMS) {
            // SMS

        }
        else if (mfaType === MfaType.TOTP){
            // TOTP(Google Autho)

        }

    };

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
                        <input type="text" style={{ width: 50 }} defaultValue={81} />
                        <input type="text" style={{ width: "calc(100% - 70px)" }} />
                        <br />
                    </>
                }
                {
                    mfaType === MfaType.TOTP &&
                    <>
                        <br />
                        <br />
                        <p>
                            Install <a href="https://play.google.com/store/apps/details?id=com.google.android.apps.authenticator2&hl=ja" target="_blank">Google Authenticator</a> on your smartphone.<br />
                            Then scan the QR code below 
                        </p>
                        <br />
                        <div className="align-center">
                            <div style={{ display: "inline-block", padding: 10, background: "white"}}>
                                <QRCodeCanvas value="https://google.com" />
                            </div>
                        </div>
                    </>
                }
                <br />
                <br />
                <div className="align-center">
                    <button onClick={onSubmit}>Setting MFA</button>
                </div>
            </div>
        </div>
    );
};