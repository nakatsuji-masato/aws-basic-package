export const handle = async () => {

        return {
        statusCode: 200,
        headers: {
            "Access-Control-Allow-Origin": "*"
        },
        body: JSON.stringify({
            status: "test3 ok .... !",
        }),
    };
};