// assemble.mjs — build the single-file DUI from the sources in src/ + assets/
// run: node dui/assemble.mjs
//
// The result (dui/index.html) is what you host / feed to MachoCreateDui: one
// file, zero external requests, ?demo for the standalone browser preview.
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

const here = path.dirname(fileURLToPath(import.meta.url));
const read = (p) => fs.readFileSync(path.join(here, p), "utf8");

const style = read("src/style.css");
const markup = read("src/markup.html");
const menuJs = read("src/menu.js");
const demoJs = read("src/demo.js");
const shell = read("src/shell.html");

const dataUri = (file, mime) =>
    `data:${mime};base64,` + fs.readFileSync(path.join(here, file)).toString("base64");

const banner = dataUri("assets/banner.jpg", "image/jpeg");
const icon = dataUri("assets/icon.png", "image/png");

const demoBlock = `(() => {
    if (!/[?&]demo/.test(location.search)) return;
    document.body.classList.add('demo');

${demoJs}
})();`;

for (const [name, text] of [["style.css", style], ["menu.js", menuJs], ["demo.js", demoJs]]) {
    if (/<\/style/i.test(text) || /<\/script/i.test(text)) {
        throw new Error(`${name} contains a closing tag and cannot be inlined`);
    }
}

let html = shell
    .replace("{{STYLE}}", () => style.trim())
    .replace("{{MARKUP}}", () => markup.trim())
    .replace("{{MENU_JS}}", () => menuJs.trim())
    .replace("{{DEMO_JS}}", () => demoBlock);

// images (both inside the markup)
html = html.replace(/__BANNER__/g, () => banner).replace(/__ICON__/g, () => icon);

if (/\{\{[A-Z_]+\}\}|__[A-Z]+__/.test(html)) throw new Error("unreplaced placeholder left in output");

fs.writeFileSync(path.join(here, "index.html"), html);
console.log(`dui/index.html ${html.length.toLocaleString()} bytes (single file, no external requests)`);
