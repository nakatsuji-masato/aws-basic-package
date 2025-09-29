import { useEffect } from "react";
import { Link } from "react-router-dom";
import { useNavigate } from "react-router-dom";
import { Authority } from "../components/Authority";
import { Routings } from "../components/Routings";

export const Page1 = () => {
    const navigator = useNavigate();

    useEffect(()=>{
        (async ()=>{
            if (!await Authority.check()) return navigator(Routings.login.path);
        })();
    }, []);

    return (
        <div>
            <h1>Page1</h1>
            <Link to="/page2">Page2へ</Link>
        </div>
    );
}