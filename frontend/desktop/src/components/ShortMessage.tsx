import { JSX, useState } from "react";
import { StaticData } from "./StaticData";

export interface IShortMessage {

    /** ShortMessage Title */
    title?: string,

    /** ShortMessage Message */
    message: string | JSX.Element,

    /** ShortMessage ClassName */
    className?: string | Array<string>,

    /** Close Button Click Event */
    onClose?: (close: () => void) => void,

    /** Timeout */
    timeout?: number,
}

export interface IShortMessageT extends IShortMessage {
    context: ShortMessage,
}

export class ShortMessage {

    public static _NAME : string = "def__shortmessage";

    /**
     * Open ShortMessage
     * @param message 
     * @returns 
     */
    public static open(message: string) : ShortMessage;

    /**
     * Open ShortMessage
     * @param shortMessage 
     * @returns 
     */
    public static open(shortMessage: IShortMessage) : ShortMessage;

    public static open(message: string | IShortMessage) {
        let shortMessage : IShortMessage = (typeof message === "string") ? { message } : message;
        const id = (Math.random() * 10000).toString();
        const context = new ShortMessage(id, shortMessage);
        const shortMessageT = shortMessage as IShortMessageT;
        shortMessageT.context = context;
        const prev = StaticData.get(this._NAME);
        StaticData.set(this._NAME, {...prev, [id] : shortMessageT});

        if (shortMessage.timeout) {
            setTimeout(()=>{
                context.close();
            }, shortMessage.timeout);
        }

        return context;
    }
    
    /**
     * All ShortMessage Close.
     */
    public static allClose() {
        StaticData.set(this._NAME, {});
    }

    private id : string | undefined;

    private defaultShortMessage : IShortMessage | undefined;

    public constructor (id: string, shortMessage: IShortMessage) {
        this.id = id;
        this.defaultShortMessage = shortMessage;
    }

    private _change(type: string, value: any) {
        let shortMessages = StaticData.get(ShortMessage._NAME);
        if (!shortMessages) shortMessages = [];
        let shortMessage = StaticData.get(ShortMessage._NAME)[this.id!];
        if (!shortMessage) shortMessage = this.defaultShortMessage;
        StaticData.set(ShortMessage._NAME, {...shortMessages, [ this.id! ]: {...shortMessage, [type]: value }});
    }

    public message(message: string) {
        this._change("message", message);
    }

    public close() {
        const { [this.id!]: _, ...shortMessages } = StaticData.get(ShortMessage._NAME);
        StaticData.set(ShortMessage._NAME, shortMessages);
    }

}

export const ShortMessageComponent = () => {

    StaticData.init(ShortMessage._NAME, useState<{[id: string] : IShortMessage}>({}));

    return (
        <>
            {
                Object.keys(StaticData.get(ShortMessage._NAME)).map((key, index)=>{
                    const shortMessage = StaticData.get(ShortMessage._NAME)[key] as IShortMessageT;
                    if (shortMessage.className) {
                        if (typeof shortMessage.className === "string") shortMessage.className = [ shortMessage.className ];
                    }
                    return (
                        <div className={"shortMessage" +(shortMessage.className ? " " + (shortMessage.className as Array<string>).join(" ") : "")} key={index}>
                            <a onClick={() => {
                                if (shortMessage.onClose) {
                                    shortMessage.onClose(shortMessage.context.close.bind(shortMessage.context)); 
                                }
                                else {
                                    shortMessage.context.close.bind(shortMessage.context)();
                                }
                            }}>×</a>
                            <span>
                                {shortMessage.title && <div className="title">{shortMessage.title}</div>}
                                <div>{shortMessage.message}</div>
                            </span>
                        </div>
                    );
                })
            }
        </>
    );

};