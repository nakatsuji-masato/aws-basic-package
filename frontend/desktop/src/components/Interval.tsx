import { useEffect, useRef } from "react";

export const Interval = (interval: number, callback: () => void) => {

    const tsm = useRef<NodeJS.Timer>(null);

    const clear = () => {
        if (tsm.current) {
            clearInterval(tsm.current);
            tsm.current = null;
        }
    };

    useEffect(()=>{
        tsm.current = setInterval(callback, interval);
    
        return ()=>{
            clear();
        };
    }, []);

    return {
        timer: tsm.current,
        clear,
    };
}