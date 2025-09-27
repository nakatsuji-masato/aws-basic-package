export const handler = async (event : any) => {
    console.log("Event:", JSON.stringify(event));

    console.log("....Default Message OK!");

    return { statusCode: 200, body: "Default Message" };
}