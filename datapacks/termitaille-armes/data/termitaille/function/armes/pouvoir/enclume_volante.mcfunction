# Enclume volante : le troisième coup écrase autour de la cible.
execute unless entity @n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8] run return 0
scoreboard players add @s termitaille.armes.enclume 1
execute if score @s termitaille.armes.enclume matches ..2 run return 0
scoreboard players set @s termitaille.armes.enclume 0
tag @s add termitaille.armes.porteur
tag @n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8] add termitaille.armes.source
execute at @n[tag=termitaille.armes.source,distance=..8] as @e[type=#termitaille:armes/ennemis,tag=!termitaille.armes.source,distance=..3.2] run damage @s 5 minecraft:player_attack by @p[tag=termitaille.armes.porteur]
# la cible vient d'encaisser le coup : le jeu ne compte que ce qui dépasse, d'où ce chiffre plus grand
execute as @n[tag=termitaille.armes.source,distance=..8] run damage @s 12 minecraft:mob_attack by @p[tag=termitaille.armes.porteur]
execute at @n[tag=termitaille.armes.source,distance=..8] run effect give @e[type=#termitaille:armes/ennemis,distance=..3.2] minecraft:slowness 2 2 true
execute at @n[tag=termitaille.armes.source,distance=..8] run particle minecraft:block{block_state:"minecraft:packed_mud"} ~ ~.2 ~ 1.4 .1 1.4 0.2 60 normal @a[distance=..64]
execute at @n[tag=termitaille.armes.source,distance=..8] run playsound minecraft:block.anvil.land player @a[distance=..48] ~ ~ ~ 0.8 0.7
tag @e[tag=termitaille.armes.source,distance=..12] remove termitaille.armes.source
tag @s remove termitaille.armes.porteur
