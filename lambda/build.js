const fs = require("fs");
const { build } = require("esbuild");
const Zip = require("adm-zip");
const crypto = require("crypto");

const createHash = (filePath) => {
  return new Promise((resolve, reject) => {
    const hash = crypto.createHash("sha256"); // 例：SHA-256 を使用
    const stream = fs.createReadStream(filePath);
    stream.on("data", (chunk) => hash.update(chunk));
    stream.on("end", () => resolve(hash.digest("hex"))); // hex で文字列化
    stream.on("error", (err) => reject(err));
  });
}

(async () => {

    let oldHashJson = {};
    if (fs.existsSync("./hash.json")) oldHashJson = require("./hash.json");

    if (!fs.existsSync("./archives")) fs.mkdirSync("./archives");

    const lists = fs.readdirSync("./src");

    let hashJson = {};

    for(let n = 0 ; n < lists.length ; n++) {
        const name = lists[n];
        const l = "src/" + name;
        const l_ = "index.ts";
        if (!fs.existsSync(l + "/" + l_)) continue;;
        if (fs.statSync(l + "/" + l_).isDirectory()) continue;

        const buildOption = {
            entryPoints: [ l + "/" + l_ ],
            outfile: l + "/index.js",
            bundle: true,
            platform: "node",
        };

        await build(buildOption);

        const nowHash = await createHash(l + "/index.js");

        let changed = true;
        if (oldHashJson[name]) {
            if (oldHashJson[name] == nowHash) changed = false;
        }

        if (changed) {
            console.log("[Lambda ZipArchive Change] " + l);

            const zip = new Zip();
            zip.addLocalFile(l + "/index.js");
            if (name === "Send_fcm") {
                zip.addLocalFile(l + "/service-account.json");
            }
            zip.writeZip("./archives/" + name + ".zip");

        }

        fs.unlinkSync(l + "/index.js");

        hashJson[name] = nowHash;
    }

    fs.writeFileSync("./hash.json", JSON.stringify(hashJson, null, "    "));

    console.log("...Lambda Build OK.");
})();
