import { useEffect } from "react";
import { Link, useNavigate } from "react-router-dom";

import { Authority } from "../components/Authority";
import { Routings } from "../components/Routings";
import { Dialog } from "../components/Dialog";
import { Test1Dialog } from "../dialogs/Test1Dialog";

export const Home = () => {
    const navigator = useNavigate();

    useEffect(()=>{
        (async ()=>{
            if (!await Authority.check()) return navigator(Routings.login.path);
        })();
    }, [])

    const openDialog1 = () => {
        Dialog.open(Test1Dialog);
    };

    return (
        <div>
            <h1>ようこそ!</h1>
            <p><button onClick={openDialog1}>Dialog Open</button></p>
            <Link to="/page1">Page1へ</Link>
        </div>
    );
}