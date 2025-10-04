import { JSX, useState } from "react";
import { StaticData } from "./StaticData";

export interface IDialog {

    /** Dialog Title */
    title?: string,

    /** Dialog Message */
    message: string | JSX.Element,

    /** Dialog ClassName */
    className?: string | Array<string>,

    /** Dialog Button Area ClassName */
    buttonsClassName?: string,

    /** Dialog Button Settings */
    buttons?: Array<IDialogButton>,
};

export interface IDialogButton {

    /** Button Text */
    text: string,

    /** Button ClassName */
    className?: string | Array<string>,

    /** Button OnClick Event */
    onClick: (close: () => void ) => void,
}

export interface IDialogT extends IDialog {
    context: Dialog,
}

export class Dialog {

    public static _NAME : string = "def__dialog";

    /**
     * ダイアログ表示
     * @param {IDialog} dialog ダイアログ情報
     */
    public static open(dialog: IDialog) {
        const id = (Math.random() * 10000).toString();
        const context = new Dialog(id, dialog);
        const dialogT = dialog as IDialogT;
        dialogT.context = context;
        const prev = StaticData.get(this._NAME);
        StaticData.set(this._NAME, {...prev, [id] : dialogT});

        console.log(StaticData.get(this._NAME));
        return context;
    }

    /**
     * 全ダイアログ強制終了
     */
    public static allClose() {
        StaticData.set(this._NAME, {});
    }

    private id : string | undefined;

    private defaultDialog : IDialog | undefined;

    public constructor(id: string, dialog: IDialog) {
        this.id = id;
        this.defaultDialog = dialog;
    }

    private _change(type: string, value: any) {
        let dialogs = StaticData.get(Dialog._NAME);
        if (!dialogs) dialogs = [];
        let dialog = StaticData.get(Dialog._NAME)[this.id!];
        if (!dialog) dialog = this.defaultDialog;
        StaticData.set(Dialog._NAME, {...dialogs, [ this.id! ]: {...dialog, [type]: value }});
    }

    public title(title: string) {
        this._change("title", title);
    }
    
    public message(message: string) {
        this._change("message", message);
    }

    public close() {
        const { [this.id!]: _, ...dialogs } = StaticData.get(Dialog._NAME);
        StaticData.set(Dialog._NAME, dialogs);
    }
}

export const DialogComponent = () => {

    StaticData.init(Dialog._NAME, useState<{[id: string] : IDialogT}>({}));

    return (
        <>
        {
            Object.keys(StaticData.get(Dialog._NAME)).map((key, index) => {
                const dialog = StaticData.get(Dialog._NAME)[key] as IDialogT;
                if (dialog.className) {
                    if (typeof dialog.className === "string") dialog.className = [ dialog.className ];
                }
                const className = "dialog" + (dialog.className ? " " + (dialog.className as Array<string>).join(" ") : "");
                return (
                    <div className={className} key={index}>
                        <div className="window">
                            {dialog. title &&
                                <h3>{dialog.title}</h3>                        
                            }
                            <div>{dialog.message}</div>
                            {
                                dialog.buttons &&
                                <div className={"foot " + (dialog.buttonsClassName ? dialog.buttonsClassName : "")}>
                                    {
                                        dialog.buttons.map((button, index) => {
                                            if (button.className) {
                                                if (typeof button.className === "string") button.className = [ button.className ];
                                            }
                                            const className = button.className ? (button.className as Array<string>).join(" ") : "";
                                            return (<a className={className} key={index} onClick={()=>{
                                                button.onClick(dialog.context.close.bind(dialog.context)); 
                                            }}>{button.text}</a>);
                                        })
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