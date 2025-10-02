import { Layout } from "../ui/Layout";

export const Ses = () => {

    return (
        <Layout>
            <div>送信先のメールアドレスを入れてください</div>
            <br />
            <input type="text" />
            <button>送信</button>
        </Layout>
    );
};