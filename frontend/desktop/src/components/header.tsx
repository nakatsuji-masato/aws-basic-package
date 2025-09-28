import { AuthUser } from "aws-amplify/auth";
import { useEffect, useState } from "react";
import { Authority } from "../lib/Authority";
import { useNavigate } from "react-router-dom";
import { Buffers } from "../lib/Buffers";

export const Header = () => {
    const navigator = useNavigate();

    Buffers.setAuthCheck(useState<false | AuthUser>(false));

    useEffect(()=>{

        (async ()=>{
            const check = await Authority.check();
            console.log(check);
            if (check) Buffers.authCheck = check;
        })();

    }, []);

    const onLogout = async () => {
        console.log("logout!");
        await Authority.logout();
        Buffers.authCheck = false;
        navigator("/login");
    };

    return (
        <header>
        <h1>ABP-FRONT</h1>
        {Buffers.authCheck &&
          <div className="auth">
            <span>ログイン中: {Buffers.authCheck.signInDetails?.loginId}</span>
            <br />
            <a onClick={onLogout}>ログアウト</a>
          </div>
        }
      </header>
    );
}