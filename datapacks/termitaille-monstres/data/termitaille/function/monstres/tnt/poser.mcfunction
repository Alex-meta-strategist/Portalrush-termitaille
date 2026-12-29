# Elle touche quelque chose : elle glisse jusqu'au sol, et la mèche brûle.
execute if block ~ ~-.6 ~ #termitaille:transparent if score @s termitaille.monstres.vol matches ..58 run return run tp @s ~ ~-.5 ~
tag @s add termitaille.posee
scoreboard players set @s termitaille.monstres.vol 0
playsound minecraft:entity.tnt.primed hostile @a[distance=..32] ~ ~ ~ 1.4 1
