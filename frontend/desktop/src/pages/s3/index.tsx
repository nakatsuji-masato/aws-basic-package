import { useEffect, useState } from "react";
import { AmplifyAuthority } from "../../components/AmplifyAuthority";
import { Layout } from "../../ui/Layout";
import { Confirm } from "../../components/Confirm";
import { InputDialog } from "../../components/InputDialog";

export const S3View = () => {

    const [ current, setCurrent ] = useState<string>("public");
    const [ list, setList ] = useState<Array<{ path: string, size?: number, contentType?: string }>>([]);

    const getList = async (path?: string) => {
        if (!path) path = current;
        const res = await AmplifyAuthority.s3GetList(path);
        setList(res);
    };

    const upload = async (e: React.ChangeEvent<HTMLInputElement>) => {
        const file = e.target.files![0];
        await AmplifyAuthority.s3Upload(current, file);
        getList();
    };

    const delFile = async(path: string) => {

        if(!await Confirm(path + " を削除しますか?")) return; 

        const res = await AmplifyAuthority.s3Delete(path);
        console.log(res);
        getList();
    };

    const makeFolder = async () => {

        const folderName = await InputDialog("作成するフォルダー名を入力してください");

        if (!folderName) return;
        const res = await AmplifyAuthority.s3Mkdir(current + "/" +folderName);
        console.log(res);
        setTimeout(()=>{
            getList();
        }, 100);
    };

    const onLink = (path: string) => {
        setCurrent(path);
        getList(path);
    };

    useEffect(()=>{
        getList();
    }, []);

    return (
        <Layout>
            <p>S3...</p>
            <div style={{ marginBottom: 5 }}>
                <label className="button">
                    アップロード
                    <input type="file" onChange={(e)=>{ upload(e); }} style={{ display: "none"}} />
                </label>
                <button style={{ marginLeft: 5}} onClick={makeFolder}>フォルダー作成</button>
            </div>
            <div>
                <div>Path: /{current}</div>
            </div>
            <table className="list">
                <thead>
                    <tr>
                        <th style={{ width: 50 }}></th>
                        <th>ファイル名</th>
                        <th style={{ width: 120 }}>形式</th>
                        <th style={{ width: 120 }}>サイズ</th>
                        <th style={{ width: 150 }}></th>
                    </tr>
                </thead>
                <tbody>
                    {
                        list.map((item, index) => {
                            return (
                                <tr key={index}>
                                    <td style={{ textAlign: "center"}}><input type="checkbox" /></td>

                                    {
                                        item.contentType === "application/x-directory" ?
                                            <td colSpan={3}>
                                                <a onClick={()=>{ onLink(item.path);}}>{item.path}</a>
                                            </td>
                                        :
                                        <>
                                            <td>{item.path}</td>
                                            <td>{item.contentType}</td>
                                            <td>{item.size}</td>
                                        </>
                                        }
                                    <td>
                                        <button className="delete" onClick={()=>{ delFile(item.path!); }}>削除</button>
                                    </td>
                                </tr>
                            );
                        })
                    }
                </tbody>
            </table>
        </Layout>
    )
};