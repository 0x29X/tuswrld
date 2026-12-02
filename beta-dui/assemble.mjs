// assemble.mjs — build the single-file DUI from src/ + assets/
// run: node dui/assemble.mjs
//
// dui/index.html is what you host / feed to MachoCreateDui: one file, zero
// external requests (the logo is inlined), ?demo for the browser preview.
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

const here = path.dirname(fileURLToPath(import.meta.url));
const read = (p) => fs.readFileSync(path.join(here, p), "utf8");

const style = read("src/style.css");
const shell = read("src/shell.html");
const panelJs = read("src/panel.js");

const icon = "data:image/png;base64," +
    fs.readFileSync(path.join(here, "assets/icon.png")).toString("base64");

for (const [name, text] of [["style.css", style], ["panel.js", panelJs]]) {
    if (/<\/style/i.test(text) || /<\/script/i.test(text)) {
        throw new Error(`${name} contains a closing tag and cannot be inlined`);
    }
}

let html = shell
    .replace("{{STYLE}}", () => style.trim())
    .replace("{{PANEL_JS}}", () => panelJs.trim());

html = html.split("{{ICON}}").join(icon);

if (/\{\{[A-Z_]+\}\}/.test(html)) throw new Error("unreplaced placeholder left in output");

fs.writeFileSync(path.join(here, "index.html"), html);
console.log(`dui/index.html ${html.length.toLocaleString()} bytes (single file, no external requests)`);
