import { IDialog } from "../components/Dialog";

export const Test2Dialog : IDialog = {
    title: "Mini Dialog",
    message: "ダイアログです...",
    buttons: [
        {
            text: "OK",
            onClick: (close) => {
                close();
            },
        }
    ]
};