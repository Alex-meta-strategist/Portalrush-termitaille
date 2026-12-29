import json, sys
from pathlib import Path
R=Path(__file__).resolve().parents[1]; I="termitaille"
def W(p,t):
    p=R/p; p.parent.mkdir(parents=True,exist_ok=True); p.write_text(t.strip('\n')+'\n','utf8',newline='\n')
def J(p,o,i=2): W(p,json.dumps(o,ensure_ascii=False,indent=i))
TRANSPARENT=["#minecraft:air","minecraft:light","minecraft:cobweb","minecraft:lantern","minecraft:soul_lantern","#minecraft:chains","#minecraft:bars","#minecraft:wool_carpets","minecraft:moss_carpet","minecraft:pale_moss_carpet","minecraft:torch","minecraft:soul_torch","minecraft:wall_torch","minecraft:soul_wall_torch","#minecraft:candles","minecraft:chest","minecraft:glass","minecraft:water","minecraft:hanging_roots","minecraft:soul_campfire","minecraft:campfire","minecraft:glow_lichen","minecraft:pointed_dripstone","minecraft:tripwire","minecraft:rail","minecraft:brown_mushroom","minecraft:red_mushroom","minecraft:dead_bush"]
