export const handler = async (event : any) => {
    console.log("Event:", JSON.stringify(event));

    console.log("....Disconnect OK!");

    return { statusCode: 200, body: "Disconnected" };
}