import { useEffect } from "react";
import { Link, useNavigate } from "react-router-dom";

import { AmplifyAuthority } from "../components/AmplifyAuthority";
import { Routings } from "../configs/Routings";
import { Dialog } from "../components/Dialog";
import { Test1Dialog } from "../dialogs/Test1Dialog";
import { Loading } from "../components/Loading";
import { Layout } from "../ui/Layout";
import { ShortMessage } from "../components/ShortMessage";
import { AlertMessage } from "../components/AlertMessage";

export const Home = () => {
    const navigator = useNavigate();
    
    useEffect(()=>{
        (async ()=>{
            if (!await AmplifyAuthority.check()) return navigator(Routings.login.path);
        })();
    }, [])

    const showShortMessage = () => {
        const d = new Date();
        ShortMessage.open({
            title: "メッセージのタイトル",
            message: (
                <>
                    <p>メッセージを表示中....</p>
                    <p>テキストテキスト</p>        
                </>
            ),
        });
    };

    const showAlertMessage = () => {
        AlertMessage.open("エラーメッセージ表示中です");

    };

    const openDialog1 = () => {
        const d = Dialog.open(Test1Dialog);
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
            <p><button onClick={showShortMessage}>ShortMessage Open</button></p>
            <p><button onClick={showAlertMessage}>AlertMessage Open</button></p>
            <p><button onClick={openDialog1}>Dialog Open</button></p>
            <p><button onClick={openLoading}>Loading Open</button></p>
            <Link to="/page1">Page1へ</Link>
        </Layout>
    );
}