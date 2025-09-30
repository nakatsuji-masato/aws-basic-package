import { useState } from "react";
import { StaticData } from "./StaticData";

export class ShortMessage {

    public static _NAME : string = "def__shortmessage";

    public static open(message: string) {
        StaticData.set(this._NAME, message);
    }
    
    public static close() {
        StaticData.remove(this._NAME);
    }
}

export const ShortMessageComponent = () => {
  
    StaticData.init(ShortMessage._NAME, useState<string>());

    const close = () => {
        StaticData.remove(ShortMessage._NAME);
    };


    return (
        <>
            {
                StaticData.get(ShortMessage._NAME)  &&
                <div className="shortMessage">
                    <a onClick={close}>×</a>
                    {StaticData.get(ShortMessage._NAME)}
                </div>
            }        
        </>
    );

};