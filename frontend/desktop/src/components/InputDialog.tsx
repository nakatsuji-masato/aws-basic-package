import { useState } from "react";
import { Dialog } from "./Dialog";

export const InputDialog = (message: string) => {

    let input = "";

    return new Promise((resolve) => {
        Dialog.open({
            message: (
                <>
                    <div style={{ marginBottom: 5}}>{message}</div>
                    <div><input type="text" style={{ width: "100%"}} onChange={(e)=>{ input = e.target.value; }} /></div>
                </>
            ),
            buttons: [
                {
                    text: "Cancel",
                    onClick: async (close: () => void) =>{
                        close();
                        resolve(null);
                    },
                },
                {
                    text:"OK",
                    onClick: async (close : () => void) =>{
                        close();
                        resolve(input);
                    },
                
                }
            ],
        });        
    });
};