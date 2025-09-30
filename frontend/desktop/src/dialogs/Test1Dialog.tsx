import { Dialog, IDialog } from "../components/Dialog";
import { Test2Dialog } from "./Test2Dialog";

export const Test1Dialog : IDialog = {
    title: "ダイアログタイトル",
    message: "テキストテキストテキストテキストテキストテキストテキストテキストテキストテキストテキスト",
    buttons: [
        {
            text: "Cancel",
            onClick: (close) => {
                close();
            },
        },
        {
            text: "OK",
            onClick: (close)=> {
                // Test2Dialogを表示
                Dialog.open(Test2Dialog);
            },
        }
    ]
};