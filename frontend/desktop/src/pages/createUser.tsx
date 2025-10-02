import { useNavigate } from "react-router-dom";

export const CreateUser = () => {
    const navigator = useNavigate();


    return (
        <>
        <div className="login_form">
            <div className="form">
                <h2>Create User</h2>
                <p>Email</p>
                <input type="text" onChange={(e)=>{}} />
                <br />
                <br />
                <p>UserID</p>
                <input type="text" onChange={(e)=>{}} />
                <br />
                <br />
                <p>Password</p>
                <input type="text" onChange={(e)=>{}} />
                <br />
                <br />
                <div className="align-center">
                    <button>アカウントをを作成</button>
                </div>
                <br />
                <a onClick={()=>{ navigator(-1) }}>戻る</a>
            </div>

        </div>
        </>
    );
};