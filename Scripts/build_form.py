#!/usr/bin/env python3
"""Generate the Stemwise Studio form; all coordinates are fixed 1260 x 800."""
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "Project" / "Sources" / "Forms" / "Studio" / "form.4DForm"
OUT.parent.mkdir(parents=True, exist_ok=True)

PLUM = "#27182F"
PLUM_SOFT = "#2B1B33"
CARD = "#FEFAF5"
PAGE = "#F7EFE5"
CORAL = "#E95645"
SAGE = "#4D725F"
INK = "#2A202B"
MUTED = "#76666F"
LINE = "#E7D7CA"
CREAM = "#FFF3EA"
OBJ = {}

def add(name, kind, left, top, width, height, **kw):
    o = {"type": kind, "left": left, "top": top, "width": width, "height": height}
    o.update(kw)
    OBJ[name] = o

def rect(name, left, top, width, height, fill, radius=0, stroke=None, stroke_width=None):
    kw = {"fill": fill}
    if radius:
        kw["borderRadius"] = radius
    if stroke:
        kw["stroke"] = stroke
    if stroke_width:
        kw["strokeWidth"] = stroke_width
    add(name, "rectangle", left, top, width, height, **kw)

def text(name, left, top, width, height, value, size=12, color=INK, weight=None, family=None, align=None):
    kw = {"text": value, "fontSize": size, "stroke": color}
    if weight:
        kw["fontWeight"] = weight
    if family:
        kw["fontFamily"] = family
    if align:
        kw["textAlign"] = align
    add(name, "text", left, top, width, height, **kw)

def inp(name, left, top, width, height, source, hint="text", size=12, color=INK, weight=None, family=None,
        align=None, fill=None, border="none", enterable=False, multiline=False, radius=None):
    kw = {
        "dataSource": source, "dataSourceTypeHint": hint, "enterable": enterable,
        "borderStyle": border, "fontSize": size, "stroke": color, "fill": fill or "transparent",
        "focusable": False if not enterable else True, "hideFocusRing": True,
    }
    if weight:
        kw["fontWeight"] = weight
    if family:
        kw["fontFamily"] = family
    if align:
        kw["textAlign"] = align
    if multiline:
        kw["multiline"] = "yes"
        kw["wordwrap"] = "normal"
    if radius:
        kw["borderRadius"] = radius
    if hint == "integer":
        kw["numberFormat"] = ""
    add(name, "input", left, top, width, height, **kw)

def button(name, left, top, width, height, label, fill, color, size=12, weight=None, style="flat", align=None,
           method=None, events=None, border=None):
    kw = {"text": label, "style": style, "fill": fill, "stroke": color, "fontSize": size}
    if weight:
        kw["fontWeight"] = weight
    if align:
        kw["textAlign"] = align
    if method:
        kw["method"] = method
    if events:
        kw["events"] = events
    if border:
        kw["borderStyle"] = border
    add(name, "button", left, top, width, height, **kw)

def checkbox(name, left, top, width, height, source):
    add(name, "checkbox", left, top, width, height,
        **{"dataSource": source, "dataSourceTypeHint": "boolean", "text": "", "style": "regular",
         "method": "ObjectMethods/check.4dm", "events": ["onClick"]})

# ---------- page backdrop and masthead ----------
rect("pageBg", 0, 78, 1260, 722, PAGE)
rect("headerBg", 0, 0, 1260, 78, PLUM)
rect("brandMark", 32, 23, 34, 34, CORAL, radius=17)
text("brandMarkText", 38, 26, 22, 28, "S", 21, "#FFFFFF", "bold", "Georgia", "center")
text("wordmark", 78, 18, 250, 30, "STEMWISE", 23, "#FFF7EF", "bold", "Avenir Next")
text("brandLine", 80, 47, 250, 16, "EVENT RECIPE BOARD", 9, "#D8C0CC", "bold", "Avenir Next")
text("headerHint", 390, 31, 380, 18, "ORDER  /  RECIPE  /  PREP", 10, "#BFA6B3", None, "Avenir Next", "center")
button("tutorialBtn", 1112, 23, 118, 32, "Tutorial", "#3A2840", "#FFF1E6", 12, "bold",
       method="ObjectMethods/tutorialBtn.4dm", events=["onClick"], border="none")

# ---------- order card with the generated composition canvas ----------
rect("orderCard", 28, 92, 620, 408, CARD, radius=22, stroke=LINE, stroke_width=1)
inp("orderKicker", 52, 110, 480, 18, "Form.orderKicker", size=10, color=CORAL, weight="bold")
inp("occasionTitle", 52, 128, 560, 44, "Form.occasionName", size=30, weight="bold", family="Georgia")
inp("occasionMeta", 52, 173, 540, 20, "Form.occasionMeta", size=12, color=MUTED)
rect("pillQtyBg", 52, 202, 132, 34, PLUM_SOFT, radius=17)
inp("pillQtyText", 62, 208, 114, 22, "Form.pillQty", size=11, color="#FFFFFF", weight="bold")
rect("pillStemsBg", 192, 202, 112, 34, CORAL, radius=17)
inp("pillStemsText", 202, 208, 94, 22, "Form.pillStems", size=11, color="#FFFFFF", weight="bold")
rect("pillShortBg", 312, 202, 152, 34, "#EFC45E", radius=17)
inp("pillShortText", 322, 208, 134, 22, "Form.pillShort", size=11, color=PLUM_SOFT, weight="bold")
text("canvasNote", 52, 244, 560, 15, "EACH VASE = ONE ARRANGEMENT   ·   STOCK SHAPES THE ALERT", 9, MUTED, "bold")
inp("canvas", 52, 263, 592, 224, "Form.canvas", hint="picture", fill="#FBF3E9", radius=14)
# Keep the image scaled without cropping.
OBJ["canvas"].update({"pictureFormat": "proportionalCenter"})

# ---------- recipe shelf ----------
rect("recipeShelf", 28, 512, 620, 92, PLUM_SOFT, radius=20)
text("recipeShelfLabel", 48, 525, 130, 16, "RECIPE SHELF", 9, "#F4D9C8", "bold")
text("recipeShelfHint", 160, 525, 360, 16, "one catalogue, three reusable stem recipes", 9, "#BFA4B3")
for i in range(3):
    button(f"recipeButton{i+1}", 48 + i * 190, 546, 180, 44, f"Recipe {i+1}", "#3B2942", "#FAE9DD", 11,
           "bold", align="left", method=f"ObjectMethods/recipe{i+1}.4dm", events=["onClick"], border="none")

# ---------- preparation checklist ----------
rect("prepCard", 28, 616, 620, 152, CARD, radius=20, stroke=LINE, stroke_width=1)
text("prepLabel", 48, 628, 200, 18, "PREP CHECKLIST", 10, CORAL, "bold")
inp("prepDoneText", 430, 628, 200, 20, "Form.prepDoneText", size=11, color=MUTED, align="right")
for i in range(1, 6):
    y = 650 + (i - 1) * 21
    checkbox(f"check{i}", 48, y, 22, 22, f"Form.tick{i}")
    inp(f"step{i}Label", 78, y + 2, 530, 22, f"Form.step{i}Label", size=12)

# ---------- live stem ledger ----------
rect("ledgerCard", 664, 92, 568, 320, CARD, radius=22, stroke=LINE, stroke_width=1)
text("ledgerLabel", 688, 111, 250, 18, "LIVE STEM LEDGER", 10, CORAL, "bold")
inp("shortageHeadline", 840, 105, 370, 32, "Form.shortageHeadline", size=19, color="#D94B38", weight="bold",
    family="Georgia", align="right")
rect("ledgerRule", 688, 142, 520, 1, "#E9DACF")
columns = [
    {"name": "name", "header": {"name": "nameHeader", "text": "INGREDIENT"}, "dataSource": "This.itemName",
     "width": 142, "minWidth": 132, "resizingMode": "legacy", "truncateMode": "none", "enterable": False},
    {"name": "per", "header": {"name": "perHeader", "text": "RECIPE EACH"}, "dataSource": "This.perText",
     "width": 128, "minWidth": 112, "resizingMode": "legacy", "truncateMode": "none", "enterable": False},
    {"name": "need", "header": {"name": "needHeader", "text": "NEED"}, "dataSource": "This.needText",
     "width": 66, "minWidth": 56, "resizingMode": "legacy", "truncateMode": "none", "enterable": False,
     "textAlign": "center"},
    {"name": "stock", "header": {"name": "stockHeader", "text": "STOCK"}, "dataSource": "This.stockText",
     "width": 66, "minWidth": 56, "resizingMode": "legacy", "truncateMode": "none", "enterable": False,
     "textAlign": "center"},
    {"name": "status", "header": {"name": "statusHeader", "text": "STATUS"}, "dataSource": "This.statusText",
     "width": 106, "minWidth": 96, "resizingMode": "legacy", "truncateMode": "none", "enterable": False,
     "textAlign": "right"},
]
add("ledgerList", "listbox", 688, 151, 520, 137,
    **{
    "dataSource": "Form.ledger", "listboxType": "collection", "columns": columns,
    "rowHeight": "32px", "fontSize": 12, "stroke": INK, "fill": CARD, "borderStyle": "none",
    "selectionMode": "none", "hideFocusRing": True,
})
inp("stockLine", 688, 297, 270, 22, "Form.stockLine", size=11, color=MUTED)
inp("calculationLine", 874, 297, 334, 22, "Form.calculationLine", size=11, color=INK, weight="bold", align="right")
text("ledgerHint", 688, 326, 520, 34,
     "Need = stems each × arrangements.  A row is flagged when the order needs more than the sample stock on hand.",
     10, MUTED)
text("ledgerSwatch", 688, 364, 520, 30, "SAMPLE INVENTORY   ·   Garden Rose 30     Silver Eucalyptus 55     Spray Rose 24", 9, "#9B8B92", "bold")

# ---------- quantity control ----------
rect("qtyCard", 664, 428, 568, 172, PLUM, radius=22)
text("qtyLabel", 688, 444, 260, 18, "ADJUST THE ORDER", 10, "#F3B8A8", "bold")
text("qtyFieldLabel", 688, 471, 140, 18, "Arrangements", 11, "#D7C2CE")
button("qtyMinus", 688, 496, 44, 46, "−", "#3B2942", "#FFF1E6", 22, "bold",
       method="ObjectMethods/qtyMinus.4dm", events=["onClick"], border="none")
inp("qtyDraft", 736, 494, 86, 50, "Form.qtyDraft", hint="integer", size=28, color="#FFF7EF", weight="bold",
    family="Georgia", align="center", fill="#33223B", border="none", enterable=True, radius=10)
button("qtyPlus", 826, 496, 44, 46, "+", "#3B2942", "#FFF1E6", 22, "bold",
       method="ObjectMethods/qtyPlus.4dm", events=["onClick"], border="none")
button("qtyApply", 884, 495, 156, 48, "Apply quantity", CORAL, "#FFFFFF", 13, "bold",
       method="ObjectMethods/qtyApply.4dm", events=["onClick"], border="none")
text("qtyHelp", 1048, 469, 160, 20, "Changes save immediately.", 10, "#BFA4B3", None, None, "right")
inp("dueLine", 688, 548, 500, 20, "Form.dueLine", size=11, color="#D7C2CE")
text("qtyRangeHint", 1048, 548, 160, 20, "allowed range  1 – 99", 9, "#9D8292", None, None, "right")

# ---------- order note / method strip ----------
rect("noteCard", 664, 616, 568, 152, "#E9EFE8", radius=22, stroke="#D5DFD4", stroke_width=1)
text("noteLabel", 688, 630, 300, 18, "EVENT NOTE", 10, SAGE, "bold")
inp("orderNote", 688, 649, 520, 60, "Form.orderNote", size=12, color="#2E3C32", multiline=True)
rect("noteRule", 688, 716, 520, 1, "#CAD9C8")
text("noteMethod", 688, 728, 520, 18,
     "NEED = STEMS EACH × ARRANGEMENTS   /   FLAG WHEN NEED > ON-HAND", 9, SAGE, "bold")

# ---------- tutorial overlay ----------
T = 778
rect("tutorialCard", T, 108, 432, 326, "#201526", radius=22, stroke=CORAL, stroke_width=2)
inp("tutorialKicker", T + 22, 126, 388, 18, "Form.tutorialKicker", size=10, color="#F3B8A8", weight="bold")
inp("tutorialTitle", T + 22, 148, 388, 36, "Form.tutorialTitle", size=20, color="#FFF7EF", weight="bold", family="Georgia")
inp("tutorialBody", T + 22, 188, 388, 122, "Form.tutorialBody", size=13, color=CREAM, multiline=True)
button("tutorialBack", T + 22, 360, 84, 40, "Back", "#3B2942", "#FAE9DD", 12, "bold",
       method="ObjectMethods/tutorialBack.4dm", events=["onClick"], border="none")
button("tutorialSkip", T + 108, 360, 100, 40, "Skip tour", "#201526", "#CDB1C1", 11,
       method="ObjectMethods/tutorialSkip.4dm", events=["onClick"], border="none")
button("tutorialNext", T + 238, 356, 172, 48, "Next", CORAL, "#FFFFFF", 13, "bold",
       method="ObjectMethods/tutorialNext.4dm", events=["onClick"], border="none")
for name in ["tutorialCard", "tutorialKicker", "tutorialTitle", "tutorialBody", "tutorialBack", "tutorialSkip", "tutorialNext"]:
    OBJ[name]["visibility"] = "hidden"

form = {
    "$4d": {"version": "1", "kind": "form"},
    "windowSizingX": "fixed",
    "windowSizingY": "fixed",
    "windowMinWidth": 1260,
    "windowMinHeight": 800,
    "width": 1260,
    "height": 800,
    "windowTitle": "Stemwise — Event Recipe Board",
    "destination": "detailScreen",
    "events": ["onLoad"],
    "method": "method.4dm",
    "pages": [
        {"objects": {}},
        {"objects": OBJ},
    ],
}
OUT.write_text(json.dumps(form, ensure_ascii=False, indent="\t") + "\n", encoding="utf-8")
print(f"{OUT} ({len(OBJ)} objects)")
