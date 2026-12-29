# Enclumouche, animation « idle », pose 25
scoreboard players set @s moteur.pose 66
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.3075f,0.17551f,0.1768f],left_rotation:[0f,0f,-0.0472f,0.9989f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.807f,-0.35699f,-0.4618f],left_rotation:[0f,0f,0.42f,0.9075f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.2802f,0.12601f,0.1768f],left_rotation:[0f,0f,0.0275f,0.9996f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.7656f,-0.38979f,-0.4618f],left_rotation:[0f,0f,-0.4381f,0.8989f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
