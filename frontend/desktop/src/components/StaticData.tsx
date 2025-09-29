import { Dispatch, SetStateAction } from "react";

class BufferUseState {

    private _useState? : [any | undefined, Dispatch<SetStateAction<any | undefined>>];

    public constructor() {}

    public init(useState: [any | undefined, Dispatch<SetStateAction<any | undefined>>]) {
        this._useState = useState;
    }

    public get(){
        return this._useState![0];
    }

    public set(value: any) {
        this._useState![1](value);
    }
}

export class StaticData {

    /**
     * メッセージ表示用
     */
    public static message = new BufferUseState();

    /**
     * アラート表示用
     */
    public static alert = new BufferUseState();

    /**
     * ログインデータ保持
     */
    public static authData = new BufferUseState();

}