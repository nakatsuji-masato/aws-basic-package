import { useState } from "react";
import { StaticData } from "./StaticData";

export class AlertMessage {

    public static _NAME : string = "def__alertmessage";

    public static open(message: string) {
        StaticData.set(this._NAME, message);
    }
    
    public static close() {
        StaticData.remove(this._NAME);
    }
}

export const AlertMessageComponent = () => {

    StaticData.init(AlertMessage._NAME, useState<string>());

    const close = () => {
        StaticData.remove(AlertMessage._NAME);
    };

    return (
        <>
            {
                StaticData.get(AlertMessage._NAME) &&
                <div className="alertMessage">
                    <a onClick={close}>×</a>
                    [ERROR!]{StaticData.get(AlertMessage._NAME)}
                </div>
            }        
        </>
    );

};