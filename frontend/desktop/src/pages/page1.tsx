import { useEffect } from "react";
import { Link } from "react-router-dom";
import { useNavigate } from "react-router-dom";
import { Authority } from "../lib/Authority";

export const Page1 = () => {
    const navigator = useNavigate();

    useEffect(()=>{
        (async ()=>{

            if (!await Authority.check()) {
                navigator("/login");
                return;
            }

        })();


    }, []);

    return (
        <div>
            <h1>Page1</h1>
            <Link to="/page2">Page2へ</Link>
        </div>
    );
}