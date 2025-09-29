import { StaticData } from "./StaticData";

export const Dialog = () => {

    const close = () => {
        StaticData.dialog.remove();
    };

    return (
        <>
        {
            Object.values(StaticData.dialog.get()!).map((dialog, index)=>{
                return (
                    <div className="dialog" key={index}>
                        <div className="window">
                            <h3>{dialog.title}</h3>
                            <div>{dialog.message}</div>
                            {
                                (dialog.ok || dialog.ng) &&
                                <div className="foot">
                                    {
                                        dialog.ok! &&
                                        <a onClick={()=>{ dialog.ok!.onClick(close); }}>{dialog.ok.text}</a>
                                    }
                                    {
                                        dialog.ng &&
                                        <a onClick={()=> { dialog.ng!.onClick(close); }}>{dialog.ng.text}</a>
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