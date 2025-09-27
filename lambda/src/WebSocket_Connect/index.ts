export const handler = async (event : any) => {
    console.log("Event:", JSON.stringify(event));

    console.log("....Connection OK!!");

    return { statusCode: 200, body: "Connection OK" };
}