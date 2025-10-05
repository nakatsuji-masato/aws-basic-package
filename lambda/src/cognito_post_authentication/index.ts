export const handle = async (event : any) => {

  console.log("ログイン成功後のイベント:", JSON.stringify(event, null, 2));

  // ここで外部APIやDynamoDBに監査ログを記録できる
  // await saveLoginLog(event.userName, new Date().toISOString());

  return event;
};