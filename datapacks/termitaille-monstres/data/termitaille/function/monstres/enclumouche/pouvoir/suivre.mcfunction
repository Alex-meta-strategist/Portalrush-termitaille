# Elle se place au-dessus de sa proie, plus vite qu'on ne court. À partir du dix-huitième tick elle ne corrige plus.
scoreboard players set #la termitaille.monstres.var 0
execute at @p[tag=moteur.proie,distance=..20] run summon minecraft:marker ~ 0 ~ {Tags:["termitaille.dessous"]}
execute positioned ~ 0 ~ if entity @e[type=minecraft:marker,tag=termitaille.dessous,distance=...45] run scoreboard players set #la termitaille.monstres.var 1
kill @e[type=minecraft:marker,tag=termitaille.dessous]
execute if score #la termitaille.monstres.var matches 1 run return 0
execute facing entity @p[tag=moteur.proie,distance=..20] feet rotated ~ 0 positioned ^ ^ ^.85 if block ~ ~.5 ~ #termitaille:transparent if block ~ ~1.6 ~ #termitaille:transparent run tp @s ~ ~ ~
