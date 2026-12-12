# © 2026 Digital - Creative - Impact. Alle Rechte vorbehalten.
from pathlib import Path
import os
import sys
import shutil

default = Path(r"C:\Digital-Creative-Impact") if os.name == "nt" else Path.home() / "Digital-Creative-Impact"
root = (Path(sys.argv[1]).expanduser() if len(sys.argv)>1 else default).resolve()
source = Path(__file__).resolve().parents[1]
category = "03_Programme_Addons_Apps_Software/Programme"
target = root / category
if source in root.parents or root == source:
    raise SystemExit("Ziel innerhalb der Quelle")
files = [p for p in source.rglob("*") if p.is_file() and not p.is_symlink() and "__pycache__" not in p.parts]
def copy_new(src, dst):
    dst.parent.mkdir(parents=True, exist_ok=True)
    try:
        with src.open("rb") as reader, dst.open("xb") as writer:
            shutil.copyfileobj(reader, writer)
    except FileExistsError:
        pass

for folder in ["","01_Chatverlauf_und_Dokumentation","02_KI_Prompts","03_Programme_Addons_Apps_Software","03_Programme_Addons_Apps_Software/Addons","03_Programme_Addons_Apps_Software/Addons/Installation","03_Programme_Addons_Apps_Software/Addons/src","03_Programme_Addons_Apps_Software/Apps","03_Programme_Addons_Apps_Software/Apps/Installation","03_Programme_Addons_Apps_Software/Apps/src","03_Programme_Addons_Apps_Software/Programme","03_Programme_Addons_Apps_Software/Programme/Installation","03_Programme_Addons_Apps_Software/Programme/src","03_Programme_Addons_Apps_Software/Software","03_Programme_Addons_Apps_Software/Software/Installation","03_Programme_Addons_Apps_Software/Software/src","04_Grafiken","04_Grafiken/Installation","04_Grafiken/src","05_Audio","05_Audio/Installation","05_Audio/src","06_Webseiten","06_Webseiten/Installation","06_Webseiten/src","07_Backups","08_Exporte_ZIP","09_Temporäre_Dateien"]:
    copy_new(source / "COPYRIGHT_URHEBERRECHT.txt", root / folder / "COPYRIGHT_URHEBERRECHT.txt")
for path in files:
    copy_new(path, target / path.relative_to(source))
print(category, target)
