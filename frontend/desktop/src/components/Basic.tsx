import { BrowserRouter, HashRouter, Route, Routes } from "react-router-dom";
import { ShortMessageComponent } from "./ShortMessage";
import { DialogComponent } from "./Dialog";
import { LoadingComponent } from "./Loading";
import { AppConfig, IRoutings, RouteBase, RouteType } from "./App";
import { JSX } from "react";
import { NaviComponent } from "./Navi";

export const Basic = () => {
    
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

    const BackgroundComponent = () => {

        return (
            <>
                {AppConfig.backgrounds && 
                    AppConfig.backgrounds!.map(func => {
                        func();
                    })
                }               
            </>
        );
    };


    const RouteComponent = () => {

        const component = (routings: IRoutings ) : JSX.Element => {

            return (
                <>
                    {Object.values(routings).map((routing, index) => {
                        if (routing instanceof RouteBase) {
                            const element = <routing.element />
                            return (<Route path={routing.path} element={element} key={index} />);
                        }
                        else {
                            return component(routing);
                        }
                        // else {
                           // return (
                               // </>
                            //);
                    })}
                </>
            );
        };

        return (
            <Routes>
                {component(AppConfig.routings)}
                {AppConfig.notFoundPage ?
                    <Route path="*" element={<AppConfig.notFoundPage />} />
                :
                    <Route path="*" element={<div>404 NotFound</div>} />
                }
            </Routes>
        );
    };

    const Component = () => {
        return (
            <>
                <ShortMessageComponent />
                <DialogComponent />
                <LoadingComponent />
                <BindComponent />
                <BackgroundComponent />
                <RouteComponent />
                <NaviComponent />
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