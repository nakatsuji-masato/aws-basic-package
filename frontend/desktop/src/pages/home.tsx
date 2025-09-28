import { useEffect } from "react";
import { Link, useNavigate } from "react-router-dom";

import { Authority } from "../lib/Authority";

export const Home = () => {
    const navigator = useNavigate();

    useEffect(()=>{
        (async ()=>{

            if (!await Authority.check()) {
                navigator("/login",);
                return;
            }

        })();
    }, [])

    return (
        <div>
            <h1>ようこそ!</h1>
            <Link to="/page1">Page1へ</Link>
        </div>
    );
}