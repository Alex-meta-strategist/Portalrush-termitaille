"""Coffres, livres, armes et armure de Termitaille, aux valeurs déjà rééquilibrées (fer affaibli : 7,2 par seconde)."""
import colorsys, re
from PIL import Image
from base import *
B="datapacks/termitaille-butin/data/termitaille/"; CL=R.parent/"Portalrush-clignombre"
U=lambda a,b:{"type":"minecraft:uniform","min":a,"max":b}
it=lambda n,a,b,w=1:{"type":"minecraft:item","name":"minecraft:"+n,"weight":w,"modifier":{"type":"minecraft:set_count","count":U(a,b)}}
en=lambda n,a=5,b=12,w=1:{"type":"minecraft:item","name":"minecraft:"+n,"weight":w,"modifier":{"type":"minecraft:enchant_with_levels","levels":U(a,b),"options":"#minecraft:in_enchanting_table"}}
t=lambda v,w=1:{"type":"minecraft:loot_table","value":"termitaille:"+v,"weight":w}
def pool(e,r=1,c=None):
    p={"rolls":r}
    if c: p["condition"]={"type":"minecraft:random_chance","chance":c}
    return {**p,"entries":e}
def coffre(n,*pools,armure=.35,diamant=.12):
    J(B+f"loot_table/coffres/{n}.json",{"type":"minecraft:chest","pools":[*pools,pool([t("armures/ouvriere")],1,armure if armure<1 else None)]})
PEU=[it("emerald",1,4,2),it("gold_ingot",1,4,2),it("iron_ingot",1,4,3),it("arrow",4,12,2),it("experience_bottle",2,5,2)]
coffre("camp",pool([it("bread",3,6),it("cooked_cod",2,5)],2),pool([t("livres/1_consignes_du_jour")]),pool(PEU,U(1,3)),armure=.2)
coffre("poudriere",pool([it("gunpowder",2,6)]),pool([t("livres/2_registre_des_pertes")],1,.8),pool([t("armes/crochet_mecheur")],1,.4),pool([*PEU,it("golden_carrot",1,3,2)],U(2,4)),pool([en("iron_chestplate"),en("iron_boots"),en("iron_pickaxe")],1,.5))
coffre("colonie",pool([t("livres/3_note_de_service")],1,.7),pool([t("armes/pioche_piochon")],1,.4),pool([it("honeycomb",2,5,2),*PEU,it("golden_apple",1,1,1)],U(2,4)),pool([en("iron_leggings"),en("iron_helmet"),en("book")],1,.5))
coffre("magasins",pool([t("livres/4_reclamation")],1,.8),pool([t("armes/enclume_volante"),t("armes/pioche_piochon")],1,.45),pool([*PEU,it("raw_iron",1,3,2),it("golden_apple",1,1,1),it("bread",2,5,2)],U(2,4)),pool([en("iron_sword"),en("iron_axe"),en("iron_pickaxe")],1,.6))
coffre("pangolosse",pool([t("armes/ecaille_pangolosse")]),pool([t("livres/5_ce_qui_roule")],1,.8),pool([it("golden_apple",1,1,2),it("experience_bottle",2,5,2),it("emerald",1,4,2),it("gold_ingot",1,4,2)],U(3,5)),pool([en("iron_chestplate"),en("iron_leggings"),en("book")]),pool([it("totem_of_undying",1,1)],1,.1),armure=1,diamant=1)
L={"1_consignes_du_jour":("Consignes du jour","Capitaine Barbesuie",["Équipage !\n\n6 h : café.\n7 h : dynamite.\n8 h : on cherche Gaston.","Rappel : une mèche courte, c'est dix pas. Une mèche très courte, c'est Gaston.","Le mur du fond sonne creux. S'il y a quelque chose derrière, c'est à nous.\n\nS'il y a quelqu'un derrière, aussi."]),
"2_registre_des_pertes":("Registre des pertes","Le quartier-maître",["Lundi : douze poutres.\nMardi : douze poutres et l'échelle.\nMercredi : la porte.","Jeudi, on a monté la garde devant les poutres.\n\nVendredi : la chaise du garde.","Elles ne volent pas. Elles rangent. J'ai vu mes poutres : triées par taille.\n\nC'est mieux fait que chez nous."]),
"3_note_de_service":("Note de service","La colonie",["Bienvenue aux nouveaux ouvriers roses à deux pattes.\n\nVous creusez mal mais avec beaucoup d'entrain.","Merci d'apporter le bois au magasin et de ne plus faire boum dans la pouponnière.","En cas de bruit de roulement :\n\n1. ne pas courir en ligne droite,\n2. laisser passer,\n3. compter les absents."]),
"4_reclamation":("Réclamation","Mèchecourte numéro 9",["Je demande une prime. On m'avait dit : « des cailloux, une journée normale ».","Ce matin une mouche m'a pris pour un clou. Elle monte, elle fait de l'ombre, elle tombe.\n\nQuand c'est à l'ombre, bougez.","J'ai signé leur contrat. La soupe est meilleure et personne ne crie.\n\nNe le dites pas au capitaine. Il a signé aussi."]),
"5_ce_qui_roule":("Ce qui roule","Gravé dans la paroi",["Il est venu pour manger. Il est resté pour les murs.","Nous avons bâti la salle ronde pour l'occuper. Des murs bien lisses. Il adore.\n\nPendant qu'il rebondit, il ne mange pas.","Au bout de quelques murs la tête lui tourne. Il se couche sur le dos et rit.\n\nPersonne n'a jamais osé en profiter."])}
for k,(ti,au,pg) in L.items():
    J(f"datapacks/termitaille-histoire/data/termitaille/loot_table/livres/{k}.json",{"type":"minecraft:chest","pools":[{"rolls":1,"entries":[{"type":"minecraft:item","name":"minecraft:written_book","modifier":{"type":"minecraft:set_components","components":{"minecraft:written_book_content":{"title":{"raw":ti},"author":au,"pages":[{"raw":{"text":x}} for x in pg],"resolved":True}}}}]}]})
W("datapacks/termitaille-histoire/data/termitaille/function/histoire/recevoir.mcfunction","# Donne les cinq livres.   /function termitaille:histoire/recevoir\n"+"\n".join(f"loot give @s loot termitaille:livres/{k}" for k in L))
# ---- armes : de 7,5 à 8,2 par seconde
G={"pioche_piochon":{"nom":"Pioche de Piochon","couleur":"gold","description":"Une vraie pioche. Chaque quatrième coup donne de l'élan","objet":"iron_pickaxe","degats":4.7,"coups_par_seconde":1.6,"usure":900,"enchantements":{"efficiency":2},"pouvoir":True,"rarete":"uncommon"},
"crochet_mecheur":{"nom":"Crochet de Mèchecourte","couleur":"red","description":"Un coup sur quatre fait sauter un pétard sur la cible","objet":"iron_sword","degats":5,"coups_par_seconde":1.6,"usure":1000,"pouvoir":True,"rarete":"uncommon"},
"enclume_volante":{"nom":"Enclume volante","couleur":"dark_aqua","description":"Un coup sur trois écrase et ralentit tout autour de la cible","objet":"iron_axe","degats":9.3,"coups_par_seconde":0.85,"usure":1200,"pouvoir":True,"rarete":"rare"},
"ecaille_pangolosse":{"nom":"Écaille de Pangolosse","couleur":"gold","description":"Toutes les 7 s, renverse les ennemis autour de la cible et te protège un instant","objet":"iron_sword","degats":5.4,"coups_par_seconde":1.5,"usure":2200,"enchantements":{"unbreaking":3},"pouvoir":True,"rarete":"epic"}}
for v in G.values(): v["affinite"]="sculk"
J("armes.json",G)
Q="datapacks/termitaille-armes/data/termitaille/"; O="termitaille.armes."
C="@n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8]"
S=f"@n[tag={O}source,distance=..8]"; E="@e[type=#termitaille:armes/ennemis"
W(Q+"function/armes/charger.mcfunction",f"# Au chargement du monde ou après /reload.\nscoreboard objectives add {O}var dummy\nscoreboard objectives add {O}pouvoir dummy\n"+"\n".join(f"scoreboard objectives add {O}{k} dummy" for k in ("pioche","petard","enclume","roule"))+f"\nscoreboard players set #t {O}var 0")
W(Q+"function/armes/tick.mcfunction",f"scoreboard players add #t {O}var 1")
compte=lambda k,n:f"""execute unless entity {C} run return 0
scoreboard players add @s {O}{k} 1
execute if score @s {O}{k} matches ..{n-1} run return 0
scoreboard players set @s {O}{k} 0
"""
W(Q+"function/armes/pouvoir/pioche_piochon.mcfunction","# Pioche de Piochon : le quatrième coup donne de l'élan.\n"+compte("pioche",4)+"effect give @s minecraft:speed 3 0 true\neffect give @s minecraft:haste 4 1 true\nplaysound minecraft:block.stone.hit player @a[distance=..32] ~ ~ ~ 1 1.4\nparticle minecraft:wax_on ~ ~.6 ~ .4 .4 .4 0 8 normal @a[distance=..48]")
def zone(titre,n,k,rayon,d1,d2,plus): return f"# {titre}\n"+(compte(k,n) if n else "")+f"""tag @s add {O}porteur
tag {C} add {O}source
execute at {S} as {E},tag=!{O}source,distance=..{rayon}] run damage @s {d1} minecraft:player_attack by @p[tag={O}porteur]
# la cible vient d'encaisser le coup : le jeu ne compte que ce qui dépasse, d'où ce chiffre plus grand
execute as {S} run damage @s {d2} minecraft:mob_attack by @p[tag={O}porteur]
{plus}
tag @e[tag={O}source,distance=..12] remove {O}source
tag @s remove {O}porteur
"""
W(Q+"function/armes/pouvoir/crochet_mecheur.mcfunction",zone("Crochet de Mèchecourte : un pétard au quatrième coup.",4,"petard",2.5,4,8,f"execute at {S} run particle minecraft:explosion ~ ~1 ~ .2 .2 .2 0 1 normal @a[distance=..48]\nexecute at {S} run particle minecraft:flame ~ ~1 ~ .3 .3 .3 0.08 20 normal @a[distance=..48]\nexecute at {S} run playsound minecraft:entity.firework_rocket.blast player @a[distance=..48] ~ ~ ~ 1.4 0.7"))
W(Q+"function/armes/pouvoir/enclume_volante.mcfunction",zone("Enclume volante : le troisième coup écrase autour de la cible.",3,"enclume",3.2,5,12,f"execute at {S} run effect give {E},distance=..3.2] minecraft:slowness 2 2 true\nexecute at {S} run particle minecraft:block{{block_state:\"minecraft:packed_mud\"}} ~ ~.2 ~ 1.4 .1 1.4 0.2 60 normal @a[distance=..64]\nexecute at {S} run playsound minecraft:block.anvil.land player @a[distance=..48] ~ ~ ~ 0.8 0.7"))
W(Q+"function/armes/pouvoir/ecaille_pangolosse.mcfunction",f"execute if score @s {O}roule > #t {O}var run return 0\nexecute unless entity {C} run return 0\nscoreboard players operation @s {O}roule = #t {O}var\nscoreboard players add @s {O}roule 140\n"+zone("Écaille de Pangolosse : toutes les 7 secondes au plus.",0,"",4,5,10,f"execute at {S} run effect give {E},tag=!termitaille.monstres.pangolosse,distance=..4] minecraft:levitation 1 3 true\neffect give @s minecraft:resistance 2 0 true\nexecute at {S} run particle minecraft:crit ~ ~.8 ~ 1.4 .4 1.4 0.4 50 normal @a[distance=..64]\nexecute at {S} run playsound minecraft:entity.armadillo.roll player @a[distance=..48] ~ ~ ~ 2 0.7"))
W(Q+"tags/entity_type/armes/ennemis.json",(CL/"datapacks/clignombre-armes/data/clignombre/tags/entity_type/armes/ennemis.json").read_text("utf8"))
W("datapacks/termitaille-terrain/data/termitaille/function/terrain/verifier.mcfunction","""# La première fois seulement : remplit les coffres, puis monte l'île.
execute unless score #installe termitaille.var matches 1 run function termitaille:butin/reinitialiser
execute unless score #installe termitaille.var matches 1 run function termitaille:terrain/installer""")
b=json.loads((CL/"datapacks/clignombre-terrain/data/clignombre/worldgen/biome/tunnel.json").read_text("utf8"))
b["attributes"].update({"minecraft:visual/fog_color":"#e8d2a6","minecraft:visual/sky_color":"#8fc4ee","minecraft:visual/water_fog_color":"#4a90a0"}); b["effects"].update({"grass_color":"#b7b35a","foliage_color":"#a9a84e","dry_foliage_color":"#b08a4a","water_color":"#4fb3c4"})
J("datapacks/termitaille-terrain/data/termitaille/worldgen/biome/mine.json",b)
# ---- l'armure : celle de Clignombre, reteinte (noir -> écailles ocre, violet -> turquoise)
PIECES={"tete":"Casque d'Ouvrière","torse":"Carapace d'Ouvrière","jambieres":"Jambières d'Ouvrière","pieds":"Bottes d'Ouvrière"}
D="La colonie en donne une à chaque nouveau. Avec un matricule"
J("armures.json",{"ouvriere":{"nom":"Armure d'Ouvrière","affinite":"sculk","matiere":"iron","description":D,"pieces":PIECES,"raretes":{"tete":"rare","torse":"epic","jambieres":"rare","pieds":"uncommon"},"enchantements":{"toutes":{"protection":1,"unbreaking":2},"torse":{"blast_protection":2},"pieds":{"feather_falling":2}}}})
def teinte(src,dst):
    i=Image.open(src).convert("RGBA"); q=i.load(); vs=[max(q[x,y][:3])/255 for y in range(i.height) for x in range(i.width) if q[x,y][3]]; haut=max(vs)
    for y in range(i.height):
        for x in range(i.width):
            r,g,b_,a=q[x,y]
            if not a: continue
            h,s,v=colorsys.rgb_to_hsv(r/255,g/255,b_/255); k=(v/haut)**.6
            if s>.45 and v>.42: c=colorsys.hsv_to_rgb(.5,.6,min(1,.45+.55*k))
            else: c=colorsys.hsv_to_rgb(.085+.02*k,.68-.25*k,.42+.54*k)
            q[x,y]=(*(int(255*z) for z in c),a)
    dst.parent.mkdir(parents=True,exist_ok=True); i.save(dst)
gl=lambda n:chr(0xE100+["nether","end","sift","sculk"].index(n))
VAL=dict(zip(PIECES,(2,4,3,2))); FENTE=dict(zip(PIECES,("helmet head","chestplate chest","leggings legs","boots feet")))
def change(s):
    for a,z in (("Armure de Soie noire","Armure d'Ouvrière"),("Capuche de Soie noire",PIECES["tete"]),("Cuirasse de Soie noire",PIECES["torse"]),("Jambières de Soie noire",PIECES["jambieres"]),("Bottes de Soie noire",PIECES["pieds"]),
                ("clignombre","termitaille"),("Clignombre","Termitaille"),("soie_noire","ouvriere"),("Filée dans le noir, par quelqu'un qui n'oublie rien",D),("projectile_protection","blast_protection"),('"end"','"sculk"'),(" End"," Sculk"),("#c58bff","#2fd6dc"),(gl("end"),gl("sculk"))): s=s.replace(a,z)
    return s
for g in [*(CL/"datapacks/clignombre-armures").rglob("*"),*(CL/"resourcepacks/clignombre-textures/assets").rglob("*")]:
    rel=g.relative_to(CL).as_posix()
    if not g.is_file() or not("armures" in rel or "equipment" in rel): continue
    n=rel.replace("clignombre","termitaille").replace("soie_noire","ouvriere")
    if g.suffix==".png": teinte(g,R/n); continue
    s=change(g.read_text("utf8"))
    m=re.search(r"loot_table/armures/ouvriere_(\w+)\.json",n)
    if m:
        d=json.loads(s); p,f=FENTE[m[1]].split()
        d["pools"][0]["entries"][0]["modifier"]["components"]["minecraft:attribute_modifiers"]=[{"type":"minecraft:armor","amount":VAL[m[1]],"operation":"add_value","id":f"minecraft:armor.{p}","slot":f}]
        s=json.dumps(d,ensure_ascii=False,indent=2)
    W(n,s)
