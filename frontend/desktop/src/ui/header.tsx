import { useEffect, useState } from "react";
import { Authority } from "../components/Authority";
import { useNavigate } from "react-router-dom";
import { StaticData } from "../components/StaticData";
import { Routings } from "../configs/Routings";
import { AuthUser } from "aws-amplify/auth";

export const Header = () => {
    const navigator = useNavigate();

    StaticData.init("authData", useState<AuthUser>());
    
    useEffect(()=>{

        (async ()=>{
            const check = await Authority.check();
            console.log(check);
            if (check) StaticData.set("authData", check);
        })();

    }, []);

    const onLogout = async () => {
        console.log("logout!");
        await Authority.logout();
        StaticData.remove("authData");
        navigator(Routings.login.path);
    };

    return (
        <>
          {StaticData.get("authData") &&
            <header>
              <h1>ABP-FRONT</h1>
              {StaticData.get("authData") &&
                <div className="auth">
                  <span>ログイン中: {StaticData.get("authData").signInDetails?.loginId}</span>
                  <br />
                  <a onClick={onLogout}>ログアウト</a>
                </div>
              }
            </header>
          }        
        </>
    );
}