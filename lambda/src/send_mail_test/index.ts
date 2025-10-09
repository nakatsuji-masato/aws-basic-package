import { SESClient, SendEmailCommand } from "@aws-sdk/client-ses";

const client = new SESClient({ region: "ap-northeast-1" }); // 東京リージョンなどに変更

export const handle = async (event : any) => {

    const request = JSON.parse(event.body);

    console.log("[EVENT]", request);

    const params = {
        Source: "info@nktj2025.xyz", // 検証済みメールアドレス
        Destination: {
            ToAddresses: [ request.send ], // 送信先
        },
        Message: {
            Subject: { 
                Data: "テストメール送信",    
                Charset: "UTF-8",
             },
            Body: {
                Text: { 
                    Data: request.message,
                    Charset: "UTF-8",
                },
                // HTML形式の場合は下記
                // Html: { Data: "<h1>Lambdaから送信</h1><p>これはテストメールです。</p>" }
            },
        },
    };

    try {

        const result = await client.send(new SendEmailCommand(params));

        console.log("✅ メール送信成功:", result);

        return { 
            statusCode: 200, 
            headers: {
                "Access-Control-Allow-Origin": "*"
            },
            body: JSON.stringify(result) 
        };
    } catch (err) {
        console.error("❌ メール送信エラー:", err);
        return { 
            statusCode: 500, 
            headers: {
                "Access-Control-Allow-Origin": "*"
            },
            body: JSON.stringify(err) 
        };
    }
};