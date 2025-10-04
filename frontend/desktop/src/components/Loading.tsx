import { useState } from "react";
import { StaticData } from "./StaticData";

export class Loading {

    public static _NAME : string = "def__loading";

    public static open(message: string) : void;

    public static open(loading: ILoading) : void;

    public static open(loading: ILoading | string) {
        if (typeof loading === "string") {
            const loading_ = {
                message: loading,
            };
            StaticData.set(this._NAME, loading_);
        }
        else {
            StaticData.set(this._NAME, loading);
        }
    }

    public static message(message: string) {
        const loading = StaticData.get(this._NAME);
        StaticData.set(this._NAME, {...loading, message});
    }

    public static close() {
        StaticData.remove(this._NAME);
    }
}

export interface ILoading {
    message: string,
    className?: string,
    button?: {
        text: string,
        onClick: (close: () => void) => void,
    },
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