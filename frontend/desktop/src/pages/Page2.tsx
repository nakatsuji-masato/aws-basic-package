import { Navi } from "../components/Navi";
import { Layout } from "../ui/Layout";

export const Page2 = () => {

    console.log(Navi.query());

    return (
        <Layout>
            <div>Page2...{Navi.query().id}</div>
        </Layout>
    )
};