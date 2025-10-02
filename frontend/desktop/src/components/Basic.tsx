import { BrowserRouter, HashRouter, Route, Routes } from "react-router-dom";
import { ShortMessageComponent } from "./ShortMessage";
import { Header } from "../ui/header";
import { AlertMessageComponent } from "./AlertMessage";
import { DialogComponent } from "./Dialog";
import { StaticData } from "./StaticData";
import { useState } from "react";
import { AuthUser } from "aws-amplify/auth";
import { LoadingComponent } from "./Loading";
import { AppConfig, IRouting, IRoutings, RouteType } from "./App";

export const Basic = () => {
    
    if (AppConfig.backgrounds) {
        AppConfig.backgrounds.map(func => {
            func();
        });
    }

    const BindComponent = () => {

        return (
            <>
                {
                    AppConfig.binds &&
                    AppConfig.binds.map((bind, index) => {
                        return (
                            <div key={index}>{bind()}</div>
                        );
                    })
                }
            </>
        );
    };

    const RouteComponent = () => {

        return (
            <Routes>
                {Object.values(AppConfig.routings).map((routing, index) => {
                    const element = <routing.element />
                    return (<Route path={routing.path} element={element} key={index} />);
                })}
            </Routes>
        );
    };

    const Component = () => {
        return (
            <>
                <ShortMessageComponent />
                <AlertMessageComponent />
                <DialogComponent />
                <LoadingComponent />
                <BindComponent />
                <RouteComponent />
            </>
        );
    };

    return (
        <>
            <div className="content">
                {AppConfig.routeType == RouteType.Browser &&
                    <BrowserRouter>
                        <Component />
                    </BrowserRouter>
                }
                {AppConfig.routeType == RouteType.Hash &&
                    <HashRouter>
                        <Component />
                    </HashRouter>
                }
            </div>
        </>
    );

};