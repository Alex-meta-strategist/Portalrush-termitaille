# Piochon, animation « death », pose 9
scoreboard players set @s moteur.pose 22
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.324f,-0.64818f,0.8061f],left_rotation:[0.067f,-0.2419f,0.1297f,0.9593f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.2592f,-0.65518f,0.7712f],left_rotation:[0.1478f,0.1551f,-0.1795f,0.9601f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.064 ~ #termitaille:transparent run tp @s ~ ~-0.5 ~
