import { useEffect } from "react";
import { Link, useNavigate } from "react-router-dom";

import { AmplifyAuthority } from "../components/AmplifyAuthority";
import { Routings } from "../configs/Routings";
import { Dialog } from "../components/Dialog";
import { Test1Dialog } from "../dialogs/Test1Dialog";
import { Loading } from "../components/Loading";
import { Layout } from "../ui/Layout";

export const Home = () => {
    const navigator = useNavigate();
    
    useEffect(()=>{
        (async ()=>{
            if (!await AmplifyAuthority.check()) return navigator(Routings.login.path);
        })();
    }, [])

    const openDialog1 = () => {
        Dialog.open(Test1Dialog);
    };

    const openLoading = () => {
        Loading.open({
            message: "読込中...",
        });
        setTimeout(()=>{
            Loading.message("1s...");
        }, 1000);
        setTimeout(()=>{
            Loading.message("2s...");
        }, 2000);
        setTimeout(()=>{
            Loading.message("3s...");
        }, 3000);
        setTimeout(()=>{
            Loading.close();
        }, 5000);
    }

    return (
        <Layout>
            <div>Hallo!</div>
            <p><button onClick={openDialog1}>Dialog Open</button></p>
            <p><button onClick={openLoading}>Loading Open</button></p>
            <Link to="/page1">Page1へ</Link>
        </Layout>
    );
}