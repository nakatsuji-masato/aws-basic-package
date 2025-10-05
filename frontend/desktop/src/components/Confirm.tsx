import { Dialog } from "./Dialog";

export const Confirm = (message: string) => {

    return new Promise((resolve) => {
        Dialog.open({
            message,
            buttons: [
                {
                    text: "Cancel",
                    onClick: async (close: () => void) =>{
                        close();
                        resolve(false);
                    },
                },
                {
                    text: "OK",
                    onClick: async (close : () => void) =>{
                        close();
                        resolve(true);
                    },
                },
            ],
        });
    });
};