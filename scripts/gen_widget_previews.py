"""One-off generator for the Android widget-picker preview thumbnails.

Produces a small vertical-gradient PNG per skin, matching the colors baked
into `WidgetSkins` in CountdownGlanceWidget.kt, so the OS "add widget"
picker shows something in the right color family instead of the old static
Santa/tree banner art. Not wired into the app build — rerun manually if a
skin's gradient stops ever change.
"""

from PIL import Image

SKINS = {
    "widget_preview_tree": ["#3FA34D", "#0B4F3E", "#0A1128"],
    "widget_preview_wreath": ["#6B2B2B", "#3A1414", "#1B0E0E"],
    "widget_preview_snowman": ["#2A4A6B", "#10263F", "#0A1128"],
    "widget_preview_sleigh": ["#16233D", "#0A1128", "#060B1E"],
    "widget_preview_gingerbread": ["#7A4A2A", "#4A2E1F", "#2A1810"],
    "widget_preview_aurora": ["#0A1128", "#1B1140", "#2E1A47", "#3D2350"],
}

SIZE = 300
OUT_DIR = r"C:\Users\Ekare\Downloads\christmascountdown\android\app\src\main\res\drawable-nodpi"


def hex_to_rgb(h):
    h = h.lstrip("#")
    return tuple(int(h[i : i + 2], 16) for i in (0, 2, 4))


def lerp(a, b, t):
    return tuple(round(a[i] + (b[i] - a[i]) * t) for i in range(3))


for name, hex_colors in SKINS.items():
    colors = [hex_to_rgb(c) for c in hex_colors]
    img = Image.new("RGB", (SIZE, SIZE))
    px = img.load()
    segments = len(colors) - 1
    for y in range(SIZE):
        t = y / (SIZE - 1)
        seg = min(int(t * segments), segments - 1)
        local_t = t * segments - seg
        color = lerp(colors[seg], colors[seg + 1], local_t)
        for x in range(SIZE):
            px[x, y] = color
    img.save(f"{OUT_DIR}\\{name}.png")
    print(f"wrote {name}.png")
