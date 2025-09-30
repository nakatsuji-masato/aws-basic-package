import { Dispatch, SetStateAction } from "react";

export class StaticData {

    private static _useStates : {[name: string] : [any | undefined, Dispatch<SetStateAction<any | undefined>>]} = {};

    public static init(name: string, useState: [any | undefined, Dispatch<SetStateAction<any | undefined>>]) {
        this._useStates[name] = useState;
    }

    public static get(name: string){
        return this._useStates[name][0];
    }

    public static set(name: string, value: any) {
        this._useStates[name][1](value);
    }

    public static add(name: string, value: any) {
        this._useStates[name][1]((prop : Array<any>) => {
            return [...prop, value];
        });
    }

    public static pop(name: string) {
        this._useStates[name][1]((prop : Array<any>) => {
            const pop = prop.slice(0, -1);
            return pop;
        });
    }

    public static remove(name: string) {
        this._useStates[name][1](undefined);
    }
}