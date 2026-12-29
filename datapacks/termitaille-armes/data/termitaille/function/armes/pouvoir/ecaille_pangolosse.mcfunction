execute if score @s termitaille.armes.roule > #t termitaille.armes.var run return 0
execute unless entity @n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8] run return 0
scoreboard players operation @s termitaille.armes.roule = #t termitaille.armes.var
scoreboard players add @s termitaille.armes.roule 140
# Écaille de Pangolosse : toutes les 7 secondes au plus.
tag @s add termitaille.armes.porteur
tag @n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8] add termitaille.armes.source
execute at @n[tag=termitaille.armes.source,distance=..8] as @e[type=#termitaille:armes/ennemis,tag=!termitaille.armes.source,distance=..4] run damage @s 5 minecraft:player_attack by @p[tag=termitaille.armes.porteur]
# la cible vient d'encaisser le coup : le jeu ne compte que ce qui dépasse, d'où ce chiffre plus grand
execute as @n[tag=termitaille.armes.source,distance=..8] run damage @s 10 minecraft:mob_attack by @p[tag=termitaille.armes.porteur]
execute at @n[tag=termitaille.armes.source,distance=..8] run effect give @e[type=#termitaille:armes/ennemis,tag=!termitaille.monstres.pangolosse,distance=..4] minecraft:levitation 1 3 true
effect give @s minecraft:resistance 2 0 true
execute at @n[tag=termitaille.armes.source,distance=..8] run particle minecraft:crit ~ ~.8 ~ 1.4 .4 1.4 0.4 50 normal @a[distance=..64]
execute at @n[tag=termitaille.armes.source,distance=..8] run playsound minecraft:entity.armadillo.roll player @a[distance=..48] ~ ~ ~ 2 0.7
tag @e[tag=termitaille.armes.source,distance=..12] remove termitaille.armes.source
tag @s remove termitaille.armes.porteur
