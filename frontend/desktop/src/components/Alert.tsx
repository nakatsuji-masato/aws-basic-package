import { Dialog } from "./Dialog";

export interface IAlert {

    title? : string,

    className?: string | Array<string>,

    buttonsClassName?: string,

    buttonText? : string,
}

export const Alert = async (message: string, options?: IAlert) => {

    return new Promise((resolve) => {
        Dialog.open({
            title: options ? options.title ? options.title : undefined : undefined,
            message,
            className: options ? options.className ? options.className : undefined : undefined,
            buttonsClassName: options ? options.buttonsClassName ? options.buttonsClassName : undefined : undefined,
            buttons: [
                {
                    text: options ? options.buttonText ? options.buttonText : "OK" : "OK",
                    onClick: (close) => {
                        close();
                        resolve(true);
                    },
                },
            ],
        });
    });
};

