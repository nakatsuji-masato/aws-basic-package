import { SNSClient, PublishCommand } from "@aws-sdk/client-sns";

// SNSクライアントの初期化（リージョンを指定）
const snsClient = new SNSClient({ region: "ap-northeast-1" }); // 東京リージョン

export const handle = async (event : any) => {

    const request = JSON.parse(event.body);

    const message = {
        default: request.message,
        email: request.message,
        sms: request.message,
    };

    const command = new PublishCommand({
        Message: JSON.stringify(message),
        MessageStructure: "json", // メッセージ構造を指定（マルチチャネル配信時）
        TopicArn: "arn:aws:sns:ap-northeast-1:050641145373:sns_test01", // TOPIC_ARN
        Subject: "LambdaからのSNS通知テスト",
    });

    try {
        const response = await snsClient.send(command);
        console.log("SNS publish success:", response);

        return {
            statusCode: 200,
            headers: {
                "Access-Control-Allow-Origin": "*"
            },
            body: JSON.stringify({ messageId: response.MessageId }),
        };
    } catch (error) {
        console.error("SNS publish error:", error);
        return {
            statusCode: 500,
            headers: {
                "Access-Control-Allow-Origin": "*"
            },
            body: JSON.stringify({ error: "Failed to publish SNS message" }),
        };
    }
};