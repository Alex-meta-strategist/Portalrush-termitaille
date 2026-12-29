# Pioche de Piochon : le quatrième coup donne de l'élan.
execute unless entity @n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8] run return 0
scoreboard players add @s termitaille.armes.pioche 1
execute if score @s termitaille.armes.pioche matches ..3 run return 0
scoreboard players set @s termitaille.armes.pioche 0
effect give @s minecraft:speed 3 0 true
effect give @s minecraft:haste 4 1 true
playsound minecraft:block.stone.hit player @a[distance=..32] ~ ~ ~ 1 1.4
particle minecraft:wax_on ~ ~.6 ~ .4 .4 .4 0 8 normal @a[distance=..48]
