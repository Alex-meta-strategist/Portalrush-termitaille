"""Fiches et pouvoirs des monstres de Termitaille (valeurs déjà rééquilibrées). Ensuite : fabriquer_monstres.py, puis relais.py"""
from base import *
son=lambda *a:{"son":list(a)}
fr=lambda *a:{"frappe":list(a)}
pa=lambda *a:{"particules":list(a)}
pv=lambda n:{"pouvoir":n}
bloc=lambda b:f'block{{block_state:"minecraft:{b}"}}'
A="termitaille.monstres."; V=A+"var"; M={}
ESP="termitaille:monstres/"; P="datapacks/termitaille-monstres/data/termitaille/function/monstres/"
AIR="#termitaille:transparent"
M["piochon"]={"nom":"Piochon","couleur":"gold","corps":"husk","echelle":0.85,"vie":66,"armure":4,"affinites":{"sculk":8},"vitesse":0.31,"vue":34,"stabilite":0,"garde":{"reveil":14,"pas":0.22},
 "distances":{"arret":1.5,"proche":2.1,"moyen":3.4,"loin":9},"sons":{"repos":["entity.silverfish.ambient",0.7,0.7],"blesse":["entity.silverfish.hurt",0.9,0.7],"mort":["entity.silverfish.death",1,0.6]},
 "attaques":{"attack":{"vise":5,"coups":{"9":[fr("^ ^.6 ^1.3",1.4,1.9),son("block.stone.hit",1,0.8),pa(bloc("packed_mud"),"^ ^.2 ^1.4",".3 .1 .3",0.1,8)]},"repos":[16,30]},
  "swing":{"vise":5,"coups":{"10":[fr("^ ^.6 ^1.2",1.7,1.9),son("entity.player.attack.sweep",0.7,1.4)]},"repos":[16,30]},
  "spawn":{"vise":0,"coups":{"2":[son("block.packed_mud.break",1,0.8),pa(bloc("packed_mud"),"~ ~.2 ~",".4 .2 .4",0.1,24)]},"repos":[4,10]}},
 "choix":[{"quand":"proche","chance":50,"action":"attack"},{"quand":"proche","action":"swing"}],
 "butin":[{"objet":"clay_ball","min":1,"max":3},{"objet":"iron_nugget","min":1,"max":4,"chance":0.4}]}
M["mechecourte"]={"nom":"Mèchecourte","couleur":"red","corps":"husk","echelle":1.12,"vie":74,"armure":8,"affinites":{"sculk":10},"vitesse":0.27,"vue":38,"stabilite":0.3,"garde":{"reveil":20,"pas":0.18},
 "distances":{"arret":2.2,"proche":2.8,"moyen":5.5,"loin":18},"sons":{"repos":["entity.pillager.ambient",0.9,0.8],"blesse":["entity.pillager.hurt",1,0.8],"mort":["entity.pillager.death",1.1,0.8]},
 "attaques":{"lancer":{"vise":11,"coups":{"2":[son("entity.tnt.primed",0.9,1.5)],"12":[pv("lancer"),son("entity.snowball.throw",1,0.5)]},"repos":[44,70]},
  "crochet":{"vise":7,"coups":{"3":[son("entity.pillager.celebrate",0.8,0.8)],"11":[fr("^ ^.9 ^1.6",1.7,2.8),son("entity.player.attack.sweep",0.9,0.8)]},"repos":[18,32]},
  "spawn":{"vise":0,"coups":{"2":[son("entity.pillager.celebrate",1,0.8)]},"repos":[4,10]}},
 "choix":[{"quand":"proche","action":"crochet"},{"quand":"loin","chance":60,"action":"lancer"}],
 "butin":[{"objet":"gunpowder","min":1,"max":3},{"objet":"gold_nugget","min":2,"max":6,"chance":0.6},{"objet":"emerald","min":1,"max":2,"chance":0.3}]}
ch={"1":[son("block.beehive.work",1.6,0.6)],"4":[pv("decoller")]}
for t in range(5,13): ch[str(t)]=[pv("monter")]
for t in range(8,18): ch.setdefault(str(t),[]).append(pv("suivre"))
for t in (13,16,19): ch.setdefault(str(t),[]).append(pv("menacer"))
ch["17"].append(son("block.anvil.place",1.2,0.6))
for t in range(22,26): ch[str(t)]=[pv("tomber")]
ch["26"]=[pv("ecraser")]
M["enclumouche"]={"nom":"Enclumouche","couleur":"dark_aqua","corps":"ravager","echelle":0.85,"vie":80,"armure":10,"affinites":{"sculk":15},"vitesse":0.28,"vue":38,"stabilite":0.5,"garde":{"reveil":18,"pas":0.2},
 "distances":{"arret":2.2,"proche":3.0,"moyen":5,"loin":12},"sons":{"repos":["entity.bee.loop",0.8,0.5],"blesse":["entity.bee.hurt",1.1,0.5],"mort":["entity.bee.death",1.3,0.4]},
 "attaques":{"bite":{"vise":6,"coups":{"10":[fr("^ ^.9 ^1.8",1.6,2.4),son("entity.fox.bite",0.9,0.7)]},"repos":[18,32]},
  "chute":{"vise":10,"coups":ch,"repos":[26,40],"pause_pouvoir":150}},
 "choix":[{"quand":"pouvoir","action":"chute"},{"quand":"proche","action":"bite"}],
 "butin":[{"objet":"iron_nugget","min":3,"max":9},{"objet":"raw_iron","min":1,"max":2,"chance":0.5},{"objet":"emerald","min":1,"max":2,"chance":0.4}]}
M["pangolosse"]={"nom":"Pangolosse","couleur":"gold","corps":"ravager","echelle":1.25,"vie":1000,"armure":32,"affinites":{"sculk":44},"vitesse":0.25,"vue":60,"stabilite":1,"chef":True,"craint_pas_le_feu":True,"garde":{"reveil":25,"pas":0.18},
 "distances":{"arret":3.4,"proche":4.8,"moyen":7.5,"loin":32},"sons":{"repos":["entity.sniffer.idle",1.8,0.6],"blesse":["entity.armadillo.hurt_reduced",1.4,0.6],"mort":["entity.sniffer.death",2,0.5]},
 "attaques":{"bite":{"vise":7,"coups":{"3":[son("entity.sniffer.sniffing",1.4,0.8)],"10":[fr("^ ^1 ^3.4",2.1,5.6),son("entity.fox.bite",1.6,0.4)]},"repos":[18,30]},
  "langue_fouet":{"vise":9,"coups":{"2":[son("entity.frog.ambient",1.8,0.4)],"12":[fr("^ ^1 ^3.6",1.5,4.6),fr("^ ^1 ^5.8",1.5,4.6),fr("^ ^1 ^7.6",1.4,4.6),son("entity.frog.tongue",2,0.5),pv("manger")]},"repos":[20,34]},
  "boule_entrer":{"vise":15,"coups":{"2":[son("entity.armadillo.roll",2,0.5)],"8":[son("entity.sniffer.digging",1.6,0.6)],"17":[pv("partir")]},"repos":[20,34],"pause_pouvoir":520}},
 "choix":[{"quand":"pouvoir","action":"boule_entrer"},{"quand":"proche","chance":60,"action":"bite"},{"quand":"proche","action":"langue_fouet"},{"quand":"moyen","chance":85,"action":"langue_fouet"}],
 "butin":[{"objet":"golden_apple","min":1,"max":1},{"objet":"armadillo_scute","min":3,"max":7},{"objet":"emerald","min":1,"max":4},{"objet":"gold_ingot","min":1,"max":4}]}
BAL=P+"pangolosse/pouvoir/"; b=ESP+"pangolosse/pouvoir/"
J("monstres.json",{"monstres":M,
 "charger":[f"scoreboard objectives add {V} dummy",f"scoreboard players set #2 {V} 2",f"scoreboard players set #18 {V} 18",f"scoreboard players set #360 {V} 360",
  "# la TNT lancée : temps de vol, puis de mèche, et vitesse en millièmes de bloc",*[f"scoreboard objectives add {A}{k} dummy" for k in ("vol","vx","vy","vz")],
  "# Pangolosse en boule : direction, rebonds faits, temps écoulé ; et l'instant où un joueur peut de nouveau être renversé",*[f"scoreboard objectives add {A}{k} dummy" for k in ("cap","rebonds","temps","dernier","touche")]],
 "tick":["# la TNT en vol ou posée",f"execute as @e[type=minecraft:block_display,tag=termitaille.tnt] at @s run function {ESP}tnt/tick",
  "# Pangolosse en boule, puis sur le dos",f"execute as @e[type=minecraft:ravager,tag=termitaille.roule] at @s run function {b}rouler",f"execute as @e[type=minecraft:ravager,tag=termitaille.etourdi] at @s run function {b}etourdi"]})
J("datapacks/termitaille-monstres/data/termitaille/tags/block/transparent.json",{"values":TRANSPARENT})
# ================================================================ la TNT de Mèchecourte
S=P+"tnt/"; s=ESP+"tnt/"
W(P+"mechecourte/pouvoir/lancer.mcfunction",f"execute if entity @a[tag=moteur.proie,distance=..32] positioned ^.4 ^1.9 ^.7 run function {s}naitre")
W(S+"naitre.mcfunction",f"""
# Une TNT part d'ici vers les pieds de la proie la plus proche. Elle n'abîme aucun bloc.
summon minecraft:block_display ~ ~ ~ {{Tags:["termitaille.tnt","termitaille.neuve"],teleport_duration:1,view_range:2f,brightness:{{sky:15,block:13}},block_state:{{Name:"minecraft:tnt"}},transformation:{{translation:[-0.35f,0f,-0.35f],left_rotation:[0f,0f,0f,1f],scale:[0.7f,0.7f,0.7f],right_rotation:[0f,0f,0f,1f]}}}}
execute as @p[tag=moteur.proie,distance=..34] store result score #x {V} run data get entity @s Pos[0] 1000
execute as @p[tag=moteur.proie,distance=..34] store result score #y {V} run data get entity @s Pos[1] 1000
execute as @p[tag=moteur.proie,distance=..34] store result score #z {V} run data get entity @s Pos[2] 1000
execute as @e[type=minecraft:block_display,tag=termitaille.neuve,distance=..1] run function {s}viser
""")
W(S+"viser.mcfunction",f"""
# Dix-huit ticks de vol, en cloche.
scoreboard players set @s {A}vol 0
"""+"\n".join(f"""execute store result score #p {V} run data get entity @s Pos[{i}] 1000
scoreboard players operation #{k} {V} -= #p {V}
scoreboard players operation #{k} {V} /= #18 {V}
scoreboard players operation @s {A}v{k} = #{k} {V}""" for i,k in enumerate("xyz"))+f"""
scoreboard players add @s {A}vy 570
tag @s remove termitaille.neuve
""")
W(S+"tick.mcfunction",f"""
scoreboard players add @s {A}vol 1
execute if entity @s[tag=termitaille.posee] run return run function {s}meche
"""+"\n".join(f"execute store result storage termitaille:tmp t.{k} double .001 run scoreboard players get @s {A}v{k}" for k in "xyz")+f"""
scoreboard players remove @s {A}vy 60
function {s}voler with storage termitaille:tmp t
particle minecraft:smoke ~ ~.8 ~ 0 0 0 0 1 normal @a[distance=..48]
""")
W(S+"voler.mcfunction",f"""
# Arguments : x, y, z (déplacement de ce tick)
$execute positioned ~$(x) ~$(y) ~$(z) unless block ~ ~ ~ {AIR} run return run function {s}poser
$tp @s ~$(x) ~$(y) ~$(z)
execute if score @s {A}vol matches 60.. run kill @s
""")
W(S+"poser.mcfunction",f"""
# Elle touche quelque chose : elle glisse jusqu'au sol, et la mèche brûle.
execute if block ~ ~-.6 ~ {AIR} if score @s {A}vol matches ..58 run return run tp @s ~ ~-.5 ~
tag @s add termitaille.posee
scoreboard players set @s {A}vol 0
playsound minecraft:entity.tnt.primed hostile @a[distance=..32] ~ ~ ~ 1.4 1
""")
CERCLE=lambda r,c,n=16,y=.15:"\n".join(f"execute rotated ~{a:g} 0 run particle minecraft:dust{{color:{c},scale:1.6}} ^ ^{y} ^{r} .05 0 .05 0 1 force @a[distance=..64]" for a in [360*i/n for i in range(n)])
W(S+"meche.mcfunction",f"""
# Une seconde et quart pour s'écarter. Le cercle rouge montre jusqu'où elle blesse.
scoreboard players operation #r {V} = @s {A}vol
scoreboard players operation #r {V} %= #2 {V}
execute if score @s {A}vol matches 1 run function {s}cercle
execute if score @s {A}vol matches 9 run function {s}cercle
execute if score @s {A}vol matches 17 run function {s}cercle
execute if score @s {A}vol matches 14 run data merge entity @s {{start_interpolation:0,interpolation_duration:10,transformation:{{translation:[-0.48f,0f,-0.48f],scale:[0.96f,0.96f,0.96f]}}}}
execute if score #r {V} matches 0 run particle minecraft:flame ~ ~.85 ~ .03 .05 .03 0.01 2 normal @a[distance=..48]
execute if score @s {A}vol matches 25.. run function {s}exploser
""")
W(S+"cercle.mcfunction",CERCLE(3,"[1.0,0.25,0.1]"))
W(S+"exploser.mcfunction",f"""
execute as @a[tag=moteur.proie,distance=..3.2] run function moteur:frapper {{degats:5,magie:50,element:"sculk",par:""}}
# les termites non plus n'aiment pas ça : attirer la TNT sur eux est une bonne idée
execute as @e[type=minecraft:husk,tag={A}piochon,distance=..3.2] run damage @s 16 minecraft:explosion
particle minecraft:explosion ~ ~.6 ~ .9 .4 .9 0 5 force @a[distance=..64]
particle minecraft:block{{block_state:"minecraft:sandstone"}} ~ ~.3 ~ 1.2 .3 1.2 0.2 50 normal @a[distance=..64]
playsound minecraft:entity.generic.explode hostile @a[distance=..64] ~ ~ ~ 1.4 1.1
kill @s
""")
# ================================================================ Enclumouche : elle monte, vise, puis tombe
Q=P+"enclumouche/pouvoir/"; q=ESP+"enclumouche/pouvoir/"
W(Q+"decoller.mcfunction","""
data merge entity @s {NoGravity:1b,Motion:[0.0d,0.0d,0.0d]}
playsound minecraft:entity.bee.loop_aggressive hostile @a[distance=..32] ~ ~ ~ 1.6 0.5
particle minecraft:cloud ~ ~.2 ~ .8 .1 .8 0.05 16 normal @a[distance=..48]
""")
W(Q+"monter.mcfunction",f"execute if block ~ ~3.4 ~ {AIR} if block ~ ~4.2 ~ {AIR} run tp @s ~ ~.55 ~")
W(Q+"suivre.mcfunction",f"""
# Elle se place au-dessus de sa proie, plus vite qu'on ne court. À partir du dix-huitième tick elle ne corrige plus.
scoreboard players set #la {V} 0
execute at @p[tag=moteur.proie,distance=..20] run summon minecraft:marker ~ 0 ~ {{Tags:["termitaille.dessous"]}}
execute positioned ~ 0 ~ if entity @e[type=minecraft:marker,tag=termitaille.dessous,distance=...45] run scoreboard players set #la {V} 1
kill @e[type=minecraft:marker,tag=termitaille.dessous]
execute if score #la {V} matches 1 run return 0
execute facing entity @p[tag=moteur.proie,distance=..20] feet rotated ~ 0 positioned ^ ^ ^.85 if block ~ ~.5 ~ {AIR} if block ~ ~1.6 ~ {AIR} run tp @s ~ ~ ~
""")
W(Q+"menacer.mcfunction",f"scoreboard players set #pas {V} 0\nexecute align y run function {q}menacer_pas")
W(Q+"menacer_pas.mcfunction",f"""
# Son ombre, au sol.
scoreboard players add #pas {V} 1
execute if score #pas {V} matches 24.. run return 0
execute if block ~ ~-1 ~ {AIR} positioned ~ ~-1 ~ run return run function {q}menacer_pas
{CERCLE(2.3,"[0.1,0.1,0.15]",14)}
particle minecraft:dust{{color:[0.15,0.15,0.2],scale:2.5}} ~ ~.1 ~ .7 0 .7 0 14 force @a[distance=..64]
""")
W(Q+"tomber.mcfunction",f"scoreboard players set #pas {V} 0\nfunction {q}tomber_pas")
W(Q+"tomber_pas.mcfunction",f"""
# Trois demi-blocs par tick au plus, sans jamais traverser le sol.
execute unless block ~ ~-.5 ~ {AIR} run return run tp @s ~ ~ ~
scoreboard players add #pas {V} 1
execute if score #pas {V} matches 4.. run return run tp @s ~ ~ ~
execute positioned ~ ~-.5 ~ run function {q}tomber_pas
""")
W(Q+"ecraser.mcfunction",f"""
data merge entity @s {{NoGravity:0b,Motion:[0.0d,0.0d,0.0d]}}
tag @s add moteur.frappeur
execute as @e[type=#moteur:cibles,distance=..2.4] run function moteur:frapper {{degats:6,magie:50,element:"sculk",par:"@n[tag=moteur.frappeur]"}}
tag @s remove moteur.frappeur
effect give @a[distance=..2.4,gamemode=!spectator] minecraft:slowness 2 2 true
playsound minecraft:block.anvil.land hostile @a[distance=..48] ~ ~ ~ 1.3 0.6
particle minecraft:block{{block_state:"minecraft:packed_mud"}} ~ ~.1 ~ 1.2 .1 1.2 0.2 60 normal @a[distance=..64]
""")
# ================================================================ Pangolosse : la boule
racine="execute on passengers if entity @s[tag=moteur.racine] run "
W(BAL+"partir.mcfunction",f"""
# Il est en boule : il part droit sur sa proie. Ses écailles arrêtent presque tout.
tag @s add termitaille.roule
scoreboard players set @s {A}rebonds 0
scoreboard players set @s {A}temps 0
scoreboard players set @s {A}dernier 0
data merge entity @s {{NoGravity:1b,Motion:[0.0d,0.0d,0.0d]}}
execute store result score @s {A}cap run data get entity @s Rotation[0]
{racine}scoreboard players set @s affinites.armure 150
{racine}scoreboard players set @s moteur.recharge 2000000000
{racine}function {ESP}pangolosse/anim/boule
playsound minecraft:entity.ravager.roar hostile @a[distance=..64] ~ ~ ~ 1.4 1.3
""")
W(BAL+"vivant.mcfunction",f"""
# #o vaut 1 s'il porte encore son modèle.
scoreboard players set #o {V} 0
{racine}scoreboard players set #o {V} 1
execute if score #o {V} matches 1 run return 1
tag @s remove termitaille.roule
tag @s remove termitaille.etourdi
return fail
""")
W(BAL+"rouler.mcfunction",f"""
# À chaque tick, en boule.
execute unless function {b}vivant run return 0
scoreboard players add @s {A}temps 1
execute if score @s {A}temps matches 300.. run return run function {b}basculer
# plus vite à chaque rebond : de 11 à 21 blocs par seconde
scoreboard players operation #p {V} = @s {A}rebonds
scoreboard players set #k {V} 8
scoreboard players operation #p {V} *= #k {V}
scoreboard players add #p {V} 55
execute if score #p {V} matches 105.. run scoreboard players set #p {V} 105
execute store result storage termitaille:tmp r.pas double .01 run scoreboard players get #p {V}
execute store result storage termitaille:tmp r.cap int 1 run scoreboard players get @s {A}cap
function {b}pas with storage termitaille:tmp r
execute at @s run function {b}passage
""")
W(BAL+"pas.mcfunction",f"""
# Arguments : cap (degrés), pas (blocs)
$execute rotated $(cap) 0 positioned ^ ^ ^$(pas) run function {b}sonder
execute if score #n {V} matches 1.. run return run function {b}rebondir
$execute rotated $(cap) 0 run tp @s ^ ^ ^$(pas) ~ 0
execute at @s run function {b}tourner
""")
W(BAL+"tourner.mcfunction","# Le modèle regarde là où la boule va.\nexecute rotated as @s on passengers on passengers run rotate @s ~ 0")
AN=(-75,-50,-25,0,25,50,75)
W(BAL+"sonder.mcfunction",f"""
# Où est le mur ? #n : nombre de directions bouchées ; #s : somme de leurs angles, par rapport à la course.
scoreboard players set #n {V} 0
scoreboard players set #s {V} 0
"""+"\n".join(f"execute rotated ~{a} 0 positioned ^ ^ ^1.65 run function {b}sonde {{a:{a}}}" for a in AN))
W(BAL+"sonde.mcfunction",f"""
execute if block ~ ~.4 ~ {AIR} if block ~ ~1.4 ~ {AIR} run return 0
scoreboard players add #n {V} 1
$scoreboard players add #s {V} $(a)
""".replace("$scoreboard players add #s "+V+" $(a)",f"$function {b}ajouter {{a:$(a)}}"))
W(BAL+"ajouter.mcfunction",f"$scoreboard players set #a {V} $(a)\nscoreboard players operation #s {V} += #a {V}")
W(BAL+"rebondir.mcfunction",f"""
# Il adore ça. L'angle du mur est la moyenne des directions bouchées ; il repart comme une bille.
# deux murs touchés coup sur coup, dans un coin, ne comptent que pour un
execute unless score @s {A}dernier > @s {A}temps run scoreboard players add @s {A}rebonds 1
scoreboard players operation @s {A}dernier = @s {A}temps
scoreboard players add @s {A}dernier 9
scoreboard players operation #s {V} /= #n {V}
scoreboard players operation #s {V} *= #2 {V}
scoreboard players operation @s {A}cap += #s {V}
scoreboard players add @s {A}cap 180
scoreboard players operation @s {A}cap %= #360 {V}
playsound minecraft:block.anvil.land hostile @a[distance=..64] ~ ~ ~ 1.2 0.5
playsound minecraft:entity.armadillo.land hostile @a[distance=..64] ~ ~ ~ 2 0.6
particle minecraft:block{{block_state:"minecraft:smooth_sandstone"}} ~ ~1.2 ~ 1.2 .9 1.2 0.2 50 normal @a[distance=..64]
particle minecraft:crit ~ ~1.3 ~ 1 .8 1 0.4 20 normal @a[distance=..64]
# cinq rebonds, ou sept quand il est en colère, et la tête lui tourne
scoreboard players set #max {V} 5
{racine}execute if score @s moteur.vie matches ..50000 run scoreboard players set #max {V} 7
execute if score @s {A}rebonds >= #max {V} run return run function {b}basculer
# un rebond sur deux, il vise
scoreboard players operation #r {V} = @s {A}rebonds
scoreboard players operation #r {V} %= #2 {V}
execute if score #r {V} matches 0 facing entity @p[tag=moteur.proie,distance=..50] feet rotated ~ 0 run function {b}viser
""")
W(BAL+"viser.mcfunction",f"""
# Droit sur sa proie, si rien ne bouche le passage.
execute positioned ^ ^ ^.8 run function {b}sonder
execute if score #n {V} matches 1.. run return 0
rotate @s ~ 0
execute store result score @s {A}cap run data get entity @s Rotation[0]
""")
W(BAL+"passage.mcfunction",f"""
# Ce qui se trouve sur son chemin.
tag @s add moteur.frappeur
execute as @a[tag=moteur.proie,distance=..2.3] unless score @s {A}touche > #t moteur.var run function {b}renverser
tag @s remove moteur.frappeur
# il ne fait pas attention aux termites
execute as @e[type=minecraft:husk,tag={A}piochon,distance=..2.2] at @s run function {b}aplatir
execute if score #q moteur.var matches 0 run playsound minecraft:block.grindstone.use hostile @a[distance=..48] ~ ~ ~ 1.4 0.5
execute if score #q moteur.var matches 0..1 run particle minecraft:block{{block_state:"minecraft:sandstone"}} ~ ~.1 ~ .7 .05 .7 0.1 8 normal @a[distance=..64]
""")
W(BAL+"renverser.mcfunction",f"""
scoreboard players operation @s {A}touche = #t moteur.var
scoreboard players add @s {A}touche 20
function moteur:frapper {{degats:5.6,magie:50,element:"sculk",par:"@n[tag=moteur.frappeur]"}}
effect give @s minecraft:levitation 1 3 true
execute at @s run playsound minecraft:entity.player.attack.knockback hostile @a[distance=..48] ~ ~ ~ 1.4 0.6
""")
W(BAL+"aplatir.mcfunction","particle minecraft:block{block_state:\"minecraft:packed_mud\"} ~ ~.5 ~ .4 .3 .4 0.1 30 normal @a[distance=..48]\nplaysound minecraft:entity.silverfish.death hostile @a[distance=..32] ~ ~ ~ 1 0.8\nkill @s")
W(BAL+"basculer.mcfunction",f"""
# Trop de rebonds : le voilà sur le dos, ventre à l'air. C'est le moment de frapper.
tag @s remove termitaille.roule
tag @s add termitaille.etourdi
scoreboard players set @s {A}temps 0
data merge entity @s {{NoGravity:0b,Motion:[0.0d,0.0d,0.0d]}}
{racine}scoreboard players set @s affinites.armure 0
{racine}function {ESP}pangolosse/anim/etourdi
title @a[distance=..60] actionbar {{text:"Pangolosse est sur le dos : frappe !",color:"gold",bold:true}}
playsound minecraft:entity.sniffer.hurt hostile @a[distance=..64] ~ ~ ~ 2 0.5
""")
W(BAL+"etourdi.mcfunction",f"""
execute unless function {b}vivant run return 0
scoreboard players add @s {A}temps 1
execute if score #q moteur.var matches 0 rotated ~ 0 run particle minecraft:wax_on ~ ~2.9 ~ .7 .15 .7 0 2 normal @a[distance=..64]
# quatre secondes et demie, puis il se remet sur ses pattes
execute if score @s {A}temps matches 90 run {racine[8:]}scoreboard players set @s affinites.armure 32
execute if score @s {A}temps matches 90 run {racine[8:]}function {ESP}pangolosse/anim/relever
execute if score @s {A}temps matches 110.. run function {b}reprendre
""".replace("run on passengers","on passengers"))
W(BAL+"reprendre.mcfunction",f"""
tag @s remove termitaille.etourdi
{racine}scoreboard players operation @s moteur.recharge = #t moteur.var
{racine}scoreboard players add @s moteur.recharge 20
{racine}function {ESP}pangolosse/fin_action
""")
W(BAL+"manger.mcfunction",f"""
# Un Piochon à portée de langue : il le gobe et reprend un peu de vie.
execute rotated ~ 0 positioned ^ ^ ^4.5 unless entity @e[type=minecraft:husk,tag={A}piochon,distance=..4] run return 0
execute rotated ~ 0 positioned ^ ^ ^4.5 as @n[type=minecraft:husk,tag={A}piochon,distance=..4] at @s run function {b}aplatir
playsound minecraft:entity.generic.eat hostile @a[distance=..48] ~ ~ ~ 2 0.5
particle minecraft:heart ~ ~2.4 ~ .8 .4 .8 0 6 normal @a[distance=..64]
{racine}scoreboard players add @s moteur.vie 3000
{racine}execute if score @s moteur.vie matches 100001.. run scoreboard players set @s moteur.vie 100000
scoreboard players set #v {V} 0
{racine}scoreboard players operation #v {V} = @s moteur.vie
execute store result entity @s Health float .01 run scoreboard players get #v {V}
""")
W(P+"evenement/tomber.mcfunction",f"""
# Un habitant de Termitaille tombe (appelée par #moteur:mort). Avec Pangolosse, la TNT s'éteint.
execute unless entity @s[tag={A}racine.pangolosse] run return 0
execute on vehicle run data modify entity @s NoGravity set value 0b
kill @e[type=minecraft:block_display,tag=termitaille.tnt,distance=..80]
""")
J("datapacks/termitaille-monstres/data/moteur/tags/function/mort.json",{"values":[ESP+"evenement/tomber"]})
