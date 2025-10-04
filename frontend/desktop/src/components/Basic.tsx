import { BrowserRouter, HashRouter, Route, Routes } from "react-router-dom";
import { ShortMessageComponent } from "./ShortMessage";
import { DialogComponent } from "./Dialog";
import { LoadingComponent } from "./Loading";
import { AppConfig, RouteType } from "./App";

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

        return (
            <Routes>
                {Object.values(AppConfig.routings).map((routing, index) => {
                    const element = <routing.element />
                    return (<Route path={routing.path} element={element} key={index} />);
                })}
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