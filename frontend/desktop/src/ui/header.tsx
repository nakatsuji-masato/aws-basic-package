import { useEffect, useState } from "react";
import { AmplifyAuthority } from "../components/AmplifyAuthority";
import { useNavigate } from "react-router-dom";
import { StaticData } from "../components/StaticData";
import { Routings } from "../configs/Routings";
import { AuthUser } from "aws-amplify/auth";

export const Header = () => {
    const navigator = useNavigate();
    
    const [ authData, setAuthData ] = useState<AuthUser>();

    useEffect(()=>{

        (async ()=>{
            const check = await AmplifyAuthority.check();
            if (!check) return navigator(Routings.login.path);
            setAuthData(check);
        })();

    }, []);

    const onLogout = async () => {
        await AmplifyAuthority.logout();
        navigator(Routings.login.path);
    };

    return (
      <header>
        <h1>ABP-FRONT</h1>
        {authData &&
            <div className="auth">
              <span>ログイン中: {authData.signInDetails?.loginId}</span>
              <br />
              <a onClick={onLogout}>ログアウト</a>
            </div>
        }
      </header>
    );
}