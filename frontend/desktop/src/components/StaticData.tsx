import { Dispatch, JSX, SetStateAction } from "react";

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

export interface IDialog {
    title: string,
    message: string | JSX.Element,
    ok?: {
        text: string,
        onClick: (close: () => void ) => void,
    },
    ng?: {
        text: string,
        onClick: (close: () => void) => void,
    },
};

class BufferUseStateDialog {

    private _useStates? : [Array<IDialog> | undefined, Dispatch<SetStateAction<Array<IDialog> | undefined>>];

    public constructor() {}

    public init(useStates: [Array<IDialog> | undefined, Dispatch<SetStateAction<Array<IDialog> | undefined>>]) {
        this._useStates = useStates;
    }

    public add(dialog: IDialog) {
        this._useStates![1](prop => {
            if (!prop) prop = [];
            return [...prop, dialog];
        });
    }

    public remove() {
        this._useStates![1](prop => {
            prop?.slice(0, -1);
            return prop;
        });
    }

    public get(){
        return this._useStates![0];
    }

    public set(value: Array<IDialog>) {
        this._useStates![1](value);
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


    /**
     * ダイアログ設定
     */
    public static dialog = new BufferUseStateDialog();

}