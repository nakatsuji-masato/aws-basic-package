import { useState } from "react";
import { AmplifyAuthority } from "../components/AmplifyAuthority";
import { Config } from "../components/Config";
import { Layout } from "../ui/Layout"
import { AlertMessage } from "../components/AlertMessage";

export const ApiView = () => {

    const [ load, setLoad ] = useState<boolean>(false);
    const [ result, setResult ] = useState<string>();

    const requestTest = async () => {

        try {
            setLoad(true);
            const res = await AmplifyAuthority.api("/test2");
            setLoad(false);
            setResult(JSON.stringify(res));
        } catch (error) {
            AlertMessage.open("APIリクエストエラー");
            console.error(error);
        }
    };

    return (
        <Layout>
            <div>API Request Test</div>
            <p><button onClick={requestTest}>Request Test</button>
            {load && <span className="loadicon"></span>}</p>
            <textarea readOnly value={result} />
        </Layout>
    )
};