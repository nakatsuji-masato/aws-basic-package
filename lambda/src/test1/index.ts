import option from "./option";

export const handle = async () => {

    return {
        statusCode: 200,
        body: JSON.stringify({
            status: "test1 ...... OK!",
            option,
        }),
    };
};