import { Link } from "react-router-dom";
import { Routings } from "../configs/Routings";

export const Sidemenu = () => {

    return (
        <nav>
            <div>
                <p><Link to={Routings.home.path}>Top</Link></p>
                <p><Link to={Routings.api.path}>API</Link></p>
                <p><Link to={Routings.s3.path}>S3 Upload</Link></p>
                <p><Link to={Routings.dynamoDb.path}>DyanmoDB</Link></p>
                <p><Link to={Routings.ses_sns.path}>AmazonSES/SNS</Link></p>
                <hr />
                <p><Link to={Routings.settings.mfa.path}>MFA Setting</Link></p>
            </div>
        </nav>
    );
};