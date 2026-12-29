# Dix-huit ticks de vol, en cloche.
scoreboard players set @s termitaille.monstres.vol 0
execute store result score #p termitaille.monstres.var run data get entity @s Pos[0] 1000
scoreboard players operation #x termitaille.monstres.var -= #p termitaille.monstres.var
scoreboard players operation #x termitaille.monstres.var /= #18 termitaille.monstres.var
scoreboard players operation @s termitaille.monstres.vx = #x termitaille.monstres.var
execute store result score #p termitaille.monstres.var run data get entity @s Pos[1] 1000
scoreboard players operation #y termitaille.monstres.var -= #p termitaille.monstres.var
scoreboard players operation #y termitaille.monstres.var /= #18 termitaille.monstres.var
scoreboard players operation @s termitaille.monstres.vy = #y termitaille.monstres.var
execute store result score #p termitaille.monstres.var run data get entity @s Pos[2] 1000
scoreboard players operation #z termitaille.monstres.var -= #p termitaille.monstres.var
scoreboard players operation #z termitaille.monstres.var /= #18 termitaille.monstres.var
scoreboard players operation @s termitaille.monstres.vz = #z termitaille.monstres.var
scoreboard players add @s termitaille.monstres.vy 570
tag @s remove termitaille.neuve
