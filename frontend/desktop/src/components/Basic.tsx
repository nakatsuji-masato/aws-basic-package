import { HashRouter, Route, Routes } from "react-router-dom";
import { Routings } from "./Routings";
import { IDialog, StaticData } from "./StaticData";
import { useState } from "react";
import { AuthUser } from "aws-amplify/auth";
import { Message } from "./Message";
import { Header } from "./header";
import { Alert } from "./Alert";
import { Dialog } from "./Dialog";


export const Basic = () => {
    
    StaticData.message.init(useState<string>());
    StaticData.alert.init(useState<string>());
    StaticData.authData.init(useState<false | AuthUser>(false));
    StaticData.dialog.init(useState<undefined | Array<IDialog>>([]));
    
    return (
        <>
            <div className="content">
                <HashRouter>                    
                    <Message />
                    <Alert />
                    <Header />
                    <Dialog />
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