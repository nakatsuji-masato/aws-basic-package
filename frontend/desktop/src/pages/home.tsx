import { useEffect } from "react";
import { Link, useNavigate } from "react-router-dom";

import { Authority } from "../components/Authority";
import { Routings } from "../components/Routings";

export const Home = () => {
    const navigator = useNavigate();

    useEffect(()=>{
        (async ()=>{

            if (!await Authority.check()) return navigator(Routings.login.path);

        })();
    }, [])

    return (
        <div>
            <h1>ようこそ!</h1>
            <p><button onClick={()=>{  }}>Dialog Open</button></p>
            <Link to="/page1">Page1へ</Link>
        </div>
    );
}