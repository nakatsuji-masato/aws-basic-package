import { useEffect, useRef, useState } from "react";
import { AmplifyAuthority } from "../components/AmplifyAuthority";
import { Layout } from "../ui/Layout";
import { Dialog } from "../components/Dialog";

export const S3View = () => {

    const [ current, setCurrent ] = useState<string>("public");
    const [ list, setList ] = useState<Array<{ path: string, size?: number, contentType?: string }>>([]);

    const getList = async () => {
        const res = await AmplifyAuthority.s3GetList(current);
        setList(res);
    };

    const upload = async (e: React.ChangeEvent<HTMLInputElement>) => {
        const file = e.target.files![0];
        await AmplifyAuthority.s3Upload(file);
        getList();
    };

    const delFile = async(path: string) => {
        Dialog.open({
            message: path + " を削除しますか?",
            buttons: [
                {
                    text: "キャンセル",
                    onClick: (close) => {
                        close();
                    },
                },
                {
                    text: "削除",
                    className: "delete",
                    onClick: async (close) => {
                        const res = await AmplifyAuthority.s3Delete(path);
                        console.log(res);
                        getList();
                        close();
                    },
                }
            ]
        })
    };

        const input = useRef<HTMLInputElement>(null);
    const makeFolder = () => {

        Dialog.open({
            title: "フォルダー作成",
            message: (
                <>
                    <div>作成するフォルダー名</div>
                    <input type="text" ref={input} />
                </>
            ),
            buttons: [
                {
                    text: "キャンセル",
                    onClick: (close)=>{
                        close();
                    },
                },
                {
                    text: "作成",
                    onClick: async (close) => {
                        const res = await AmplifyAuthority.s3Mkdir(current + "/" +input.current?.value!);
                        console.log(res);
                        getList();
                        close();
                    },
                },
            ],
        });

        return (
            <></>
        );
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
                                            <td colSpan={3}>{item.path}</td>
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