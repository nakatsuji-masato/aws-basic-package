import { useState } from "react";
import { Layout } from "../ui/Layout";
import { AmplifyAuthority } from "../components/AmplifyAuthority";
import { Dialog } from "../components/Dialog";

export const SesSns = () => {

    const [ smsEmail, setSmsEmail ] = useState<string>();
    const [ smsMessage, setMsmMessage ] = useState<string>();
    const [ snsMessage, setSnsMessage ] = useState<string>();

    const onSMSSend = async() => {

        const res = await AmplifyAuthority.api("/send_mail_test", {
            method: "POST",
            body: JSON.stringify({
                send: smsEmail,
                message: smsMessage,
            })
        });

        console.log(res);

        Dialog.open({
            message: "メール配信が完了しました",
            buttons: [
                {
                    text: "OK",
                    onClick: (close)=>{
                        close();
                    },
                },
            ],
        });
    };

    const onSnsSend = async() => {

        const res = await AmplifyAuthority.api("/send_sns_test", {
            method: "POST",
            body: JSON.stringify({
                message: snsMessage,
            })
        });

        console.log(res);

        Dialog.open({
            message: "SNSメール通知が完了しました",
            buttons: [
                {
                    text: "OK",
                    onClick: (close)=>{
                        close();
                    },
                },
            ],
        });
    };

    return (
        <Layout>
            <h3>AmaoznSES Test</h3>
            <div>送信先メールアドレス</div>
            <input type="text" style={{ width: "100%" }} onChange={(e)=>{ setSmsEmail(e.target.value); }} />
            <br />
            <br />
            <div>メッセージ内容</div>
            <textarea defaultValue="AmazonSESを使ったメール通知テストです..." style={{ height: 100 }} onChange={(e)=>{ setMsmMessage(e.target.value);}} />
            <br />
            <br />
            <button onClick={onSMSSend}>送信</button>
            <br />
            <br />
            <hr />
            <br />
            <h3>AmazonSNS Test</h3>
            <div>メッセージ内容</div>
            <textarea defaultValue="AmazonSNSでの通知テストです..." style={{ height: 100 }} onChange={(e)=>{ setSnsMessage(e.target.value);}} />
            <br />
            <br />
            <button onClick={onSnsSend}>送信</button>
        </Layout>
    );
};