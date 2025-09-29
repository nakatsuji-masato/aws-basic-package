import { useEffect } from "react";
import { Authority } from "./Authority";
import { useNavigate } from "react-router-dom";
import { StaticData } from "./StaticData";
import { Routings } from "./Routings";

export const Header = () => {
    const navigator = useNavigate();

    useEffect(()=>{

        (async ()=>{
            const check = await Authority.check();
            console.log(check);
            if (check) StaticData.authData.set(check);
        })();

    }, []);

    const onLogout = async () => {
        console.log("logout!");
        await Authority.logout();
        StaticData.authData.set(false);
        navigator(Routings.login.path);
    };

    return (
        <>
          {StaticData.authData.get() &&
            <header>
              <h1>ABP-FRONT</h1>
              {StaticData.authData.get() &&
                <div className="auth">
                  <span>ログイン中: {StaticData.authData.get().signInDetails?.loginId}</span>
                  <br />
                  <a onClick={onLogout}>ログアウト</a>
                </div>
              }
            </header>
          }        
        </>
    );
}