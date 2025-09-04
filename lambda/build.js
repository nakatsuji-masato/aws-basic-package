const fs = require("fs");
const { build } = require("esbuild");
const Zip = require("adm-zip");

(async () => {

    if (!fs.existsSync("./archives")) fs.mkdirSync("./archives");

    const lists = fs.readdirSync("./src");

    for(let n = 0 ; n < lists.length ; n++) {
        const name = lists[n];
        const l = "src/" + name;
        const l_ = "index.ts";
        if (!fs.existsSync(l + "/" + l_)) continue;;
        if (fs.statSync(l + "/" + l_).isDirectory()) continue;

        console.log("[Lambda Bundle] " + name);

        const buildOption = {
            entryPoints: [ l + "/" + l_ ],
            outfile: l + "/index.js",
            bundle: true,
            platform: "node",
        };

        await build(buildOption);

        console.log("[Lambda ZipArchive] " + l);

        const zip = new Zip();
        zip.addLocalFile(l + "/index.js");
        if (name === "Send_fcm") {
            zip.addLocalFile(l + "/service-account.json");
        }
        zip.writeZip("./archives/" + name + ".zip");

        fs.unlinkSync(l + "/index.js");
    }

    console.log("...Lambda Build OK.");
})();
