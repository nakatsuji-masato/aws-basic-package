import { JSX, ReactNode } from "react";
import { Header } from "./header";
import { Sidemenu } from "./sidemenu";

export const Layout = (props: { children : ReactNode }) => {

    return (
        <>
            <Header />
            <div className="contentfloat">
                <Sidemenu />
                <main>{props.children}</main>
            </div>
        </>
    );

};