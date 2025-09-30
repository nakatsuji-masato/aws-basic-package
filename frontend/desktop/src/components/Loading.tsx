import { useState } from "react";
import { StaticData } from "./StaticData";

export class Loading {

    public static _NAME : string = "def__loading";

    public static open(loading: ILoading) {
        StaticData.set(this._NAME, loading);
    }

    public static message(message: string) {
        StaticData.set(this._NAME, {
            message,
        });
    }

    public static close() {
        StaticData.remove(this._NAME);
    }
}

export interface ILoading {
    message: string,
}

export const LoadingComponent = () => {

    StaticData.init(Loading._NAME, useState<ILoading>());
    
    return (
        <>
            {
                StaticData.get(Loading._NAME) &&
                <div className="loading">
                    <div className="window">
                        <div className="icon"></div>
                        <div className="text">{StaticData.get(Loading._NAME).message}</div>
                    </div>
                </div>
            }
        </>
    )
};