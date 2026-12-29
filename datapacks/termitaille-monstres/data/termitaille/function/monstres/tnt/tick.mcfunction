scoreboard players add @s termitaille.monstres.vol 1
execute if entity @s[tag=termitaille.posee] run return run function termitaille:monstres/tnt/meche
execute store result storage termitaille:tmp t.x double .001 run scoreboard players get @s termitaille.monstres.vx
execute store result storage termitaille:tmp t.y double .001 run scoreboard players get @s termitaille.monstres.vy
execute store result storage termitaille:tmp t.z double .001 run scoreboard players get @s termitaille.monstres.vz
scoreboard players remove @s termitaille.monstres.vy 60
function termitaille:monstres/tnt/voler with storage termitaille:tmp t
particle minecraft:smoke ~ ~.8 ~ 0 0 0 0 1 normal @a[distance=..48]
