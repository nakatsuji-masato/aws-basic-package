import { IShortMessage, ShortMessage } from "./ShortMessage";

export class AlertMessage {
    
    public static open(message: string) : ShortMessage;

    public static open(alertMessage: IShortMessage) : ShortMessage;

    public static open(message: any) {
        const alertMessage = typeof message === "string" ? { message } : message;
        alertMessage.className = [ "alert" ];
        return ShortMessage.open(alertMessage);
    }

    public static allClose() {
        ShortMessage.allClose();
    }
}