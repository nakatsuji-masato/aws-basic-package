import { HashRouter, Route, Routes } from "react-router-dom";
import { Routings } from "./Routings";
import { ShortMessageComponent } from "./ShortMessage";
import { Header } from "./header";
import { AlertMessageComponent } from "./AlertMessage";
import { DialogComponent } from "./Dialog";
import { StaticData } from "./StaticData";
import { useState } from "react";
import { AuthUser } from "aws-amplify/auth";
import { LoadingComponent } from "./Loading";

export const Basic = () => {
    
    StaticData.init("authData", useState<AuthUser>());

    return (
        <>
            <div className="content">
                <HashRouter>
                    <Header />
                    <ShortMessageComponent />
                    <AlertMessageComponent />
                    <DialogComponent />
                    <LoadingComponent />
                    <Routes>
                        {Object.values(Routings).map((routing, index) => {
                            const element = <routing.element />
                            return (<Route path={routing.path} element={element} key={index} />);
                        })}
                    </Routes>
                </HashRouter>
            </div>
        </>
    );

};