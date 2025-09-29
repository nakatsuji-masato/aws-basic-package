import { StaticData } from "./StaticData";

export const Message = () => {
  
    const close = () => {
        StaticData.message.set(null);
    };

    return (
        <>
            {
                StaticData.message.get() &&
                <div className="shortMessage">
                    <a onClick={close}>×</a>
                    {StaticData.message.get()}
                </div>
            }        
        </>
    );

};