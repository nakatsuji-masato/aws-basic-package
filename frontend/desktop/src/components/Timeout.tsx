import { useEffect, useRef } from "react";

export const Timeout = (interval: number, callback: () => void) => {

    const tsm = useRef<NodeJS.Timeout>(null);

    const clear = () => {
        if (tsm.current) {
            clearTimeout(tsm.current);
            tsm.current = null;
        }
    };

    useEffect(()=>{
        tsm.current = setTimeout(callback, interval);
    
        return ()=>{
            clear();
        };
    }, []);

    return {
        timer: tsm.current,
        clear,
    };
}