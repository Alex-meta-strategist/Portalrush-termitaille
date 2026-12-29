# Une seconde et quart pour s'écarter. Le cercle rouge montre jusqu'où elle blesse.
scoreboard players operation #r termitaille.monstres.var = @s termitaille.monstres.vol
scoreboard players operation #r termitaille.monstres.var %= #2 termitaille.monstres.var
execute if score @s termitaille.monstres.vol matches 1 run function termitaille:monstres/tnt/cercle
execute if score @s termitaille.monstres.vol matches 9 run function termitaille:monstres/tnt/cercle
execute if score @s termitaille.monstres.vol matches 17 run function termitaille:monstres/tnt/cercle
execute if score @s termitaille.monstres.vol matches 14 run data merge entity @s {start_interpolation:0,interpolation_duration:10,transformation:{translation:[-0.48f,0f,-0.48f],scale:[0.96f,0.96f,0.96f]}}
execute if score #r termitaille.monstres.var matches 0 run particle minecraft:flame ~ ~.85 ~ .03 .05 .03 0.01 2 normal @a[distance=..48]
execute if score @s termitaille.monstres.vol matches 25.. run function termitaille:monstres/tnt/exploser
