# Crochet de Mèchecourte : un pétard au quatrième coup.
execute unless entity @n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8] run return 0
scoreboard players add @s termitaille.armes.petard 1
execute if score @s termitaille.armes.petard matches ..3 run return 0
scoreboard players set @s termitaille.armes.petard 0
tag @s add termitaille.armes.porteur
tag @n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8] add termitaille.armes.source
execute at @n[tag=termitaille.armes.source,distance=..8] as @e[type=#termitaille:armes/ennemis,tag=!termitaille.armes.source,distance=..2.5] run damage @s 4 minecraft:player_attack by @p[tag=termitaille.armes.porteur]
# la cible vient d'encaisser le coup : le jeu ne compte que ce qui dépasse, d'où ce chiffre plus grand
execute as @n[tag=termitaille.armes.source,distance=..8] run damage @s 8 minecraft:mob_attack by @p[tag=termitaille.armes.porteur]
execute at @n[tag=termitaille.armes.source,distance=..8] run particle minecraft:explosion ~ ~1 ~ .2 .2 .2 0 1 normal @a[distance=..48]
execute at @n[tag=termitaille.armes.source,distance=..8] run particle minecraft:flame ~ ~1 ~ .3 .3 .3 0.08 20 normal @a[distance=..48]
execute at @n[tag=termitaille.armes.source,distance=..8] run playsound minecraft:entity.firework_rocket.blast player @a[distance=..48] ~ ~ ~ 1.4 0.7
tag @e[tag=termitaille.armes.source,distance=..12] remove termitaille.armes.source
tag @s remove termitaille.armes.porteur
