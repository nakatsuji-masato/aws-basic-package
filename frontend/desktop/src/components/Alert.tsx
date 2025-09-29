import { StaticData } from "./StaticData";

export const Alert = () => {

    const close = () => {
        StaticData.alert.set(null);
    };

    return (
        <>
            {
                StaticData.alert.get() &&
                <div className="alertMessage">
                    <a onClick={close}>×</a>
                    [ERROR!]{StaticData.alert.get()}
                </div>
            }        
        </>
    );

};