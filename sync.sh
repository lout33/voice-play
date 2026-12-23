#!/usr/bin/env python3
import pathlib

src = pathlib.Path("/Users/pepe/Documents/life5/projects/ai_content_all_in/voice-gym/voice-play.html")
dst = pathlib.Path(__file__).resolve().parent / "index.html"

html = src.read_text(encoding="utf-8")

pwa_head = (
    '<link rel="manifest" href="./manifest.webmanifest">\n'
    '<link rel="icon" href="./icon.svg" type="image/svg+xml">\n'
    '<link rel="apple-touch-icon" href="./icon-192.png">'
)

target_icon = '<link rel="icon" href="data:image/svg+xml,<svg xmlns=\'http://www.w3.org/2000/svg\' viewBox=\'0 0 100 100\'><text y=\'.9em\' font-size=\'90\'>🎮</text></svg>">'
assert target_icon in html, "Expected favicon link in voice-play.html"
html = html.replace(target_icon, pwa_head, 1)

target_boot = "    requestAnimationFrame(tick);\n  }"
sw_snippet = (
    "    if (\"serviceWorker\" in navigator && location.protocol === \"https:\") {\n"
    "      navigator.serviceWorker.register(\"./sw.js\").catch(() => {});\n"
    "    }\n"
    "    requestAnimationFrame(tick);\n  }"
)
assert target_boot in html, "Expected requestAnimationFrame(tick) inside boot()"
html = html.replace(target_boot, sw_snippet, 1)

dst.write_text(html, encoding="utf-8")
print(f"Synced {src} -> {dst}")
