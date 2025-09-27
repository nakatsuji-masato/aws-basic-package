/**
 * CloudFront Viewer Request
 * Wordpressアクセスブロック用
 */

function handler(event) {
    var request = event.request;
    var uri = request.uri;

    // ブロックしたいパスのパターンを正規表現で定義
    // /wp-admin/, /wp-login.php, /wordpress/ などを含む
    var blockedPatterns = [
        /^\/wp-admin(\/.*)?$/,
        /^\/wp-login\.php$/,
        /^\/wordpress(\/.*)?$/
    ];

    // いずれかのパターンに一致するかチェック
    for (var i = 0; i < blockedPatterns.length; i++) {
        if (blockedPatterns[i].test(uri)) {
            // パターンに一致した場合、403 Forbiddenレスポンスを返す
            var response = {
                statusCode: 403,
                statusDescription: 'Forbidden',
                headers: {
                    'content-type': {
                        value: 'text/plain'
                    }
                },
                body: 'Access to this resource is denied.'
            };
            return response;
        }
    }

    // ブロック対象外のパスはそのままリクエストを通過させる
    return request;
}
