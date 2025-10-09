import { NavigateFunction, NavigateOptions, useNavigate, useParams } from "react-router-dom";

let navigate : NavigateFunction;

export class Navi {

    public static go(path: string, args?: {[name: string] : string | number}, options?: NavigateOptions) {
        let path_ = path;
        if (args) {
            const c = Object.keys(args)
            for(let n = 0 ; n < c.length ; n++) {
                const key = c[n];
                const value = args[key];
                path_ = path_.split(":" + key).join(value.toString());
            }            
        }
        navigate(path_, options);
    }

    public static back() {
        navigate(-1);
    }

    public static query() {
        return (()=>{
            return useParams();
        })();
    }
}

export const NaviComponent = () => {
    navigate = useNavigate();
    return (<></>);
}