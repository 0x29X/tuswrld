// deploy.mjs — stage the DUI for upload to https://tuswrld.xyz/dui/
// run: node dui/deploy.mjs
// upload the contents of dui/deploy/ to a folder named "dui" on the host
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

const here = path.dirname(fileURLToPath(import.meta.url));
const out = path.join(here, "deploy");

fs.rmSync(out, { recursive: true, force: true });
fs.mkdirSync(out, { recursive: true });

const html = fs.readFileSync(path.join(here, "index.html"), "utf8");
fs.writeFileSync(path.join(out, "index.html"), html);

// Cloudflare Pages / Netlify honour this; harmless elsewhere
fs.writeFileSync(
  path.join(out, "_headers"),
  [
    "/*",
    "  X-Content-Type-Options: nosniff",
    "  Access-Control-Allow-Origin: *",
    "",
    "/index.html",
    "  Cache-Control: no-cache, must-revalidate",
    ""
  ].join("\n")
);

// Apache/nginx hosts without _headers support still get the right type
fs.writeFileSync(path.join(out, ".htaccess"), "AddType text/html .html\n");

const n = (p) => fs.statSync(path.join(out, p)).size;
console.log("staged dui/deploy/");
for (const f of fs.readdirSync(out)) console.log(`  ${f.padEnd(12)} ${n(f)} bytes`);
console.log("\nupload -> https://tuswrld.xyz/dui/  (folder name must be exactly: dui)");
console.log("check  -> curl -sI https://tuswrld.xyz/dui/ | head -1");
