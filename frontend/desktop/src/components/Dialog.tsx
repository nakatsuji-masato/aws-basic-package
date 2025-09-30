import { JSX, useState } from "react";
import { StaticData } from "./StaticData";

export interface IDialog {
    title: string,
    message: string | JSX.Element,
    buttons?: Array<IDialogButton>
};

export interface IDialogButton {
    text: string,
    onClick: (close: () => void ) => void,
}

export class Dialog {

    public static _NAME : string = "def__dialog";

    /**
     * ダイアログ表示
     * @param {IDialog} dialog ダイアログ情報
     */
    public static open(dialog: IDialog) {
        StaticData.add(this._NAME, dialog);
    }
    
    public static allClose() {
        StaticData.remove(this._NAME);
    }

}

export const DialogComponent = () => {

    StaticData.init(Dialog._NAME, useState<Array<IDialog> >([]));

    const close = () => {
        StaticData.pop(Dialog._NAME);
    };

    return (
        <>
        {
            Object.values<IDialog>(StaticData.get(Dialog._NAME)).map((dialog, index)=>{
                return (
                    <div className="dialog" key={index}>
                        <div className="window">
                            <h3>{dialog.title}</h3>
                            <div>{dialog.message}</div>
                            {
                                dialog.buttons &&
                                <div className="foot">
                                    {
                                        dialog.buttons.map(button => (
                                            <a onClick={()=>{ button.onClick(close); }}>{button.text}</a>
                                        ))
                                    }
                                </div>
                            }
                        </div>
                    </div>
                );
            })
        }
        </>
    );

};