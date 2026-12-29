# Mèchecourte, animation « spawn », pose 7
scoreboard players set @s moteur.pose 76
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.175f,-1.71534f,0.0649f],left_rotation:[-0.2125f,0f,0f,0.9772f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.175f,-2.04494f,0.0956f],left_rotation:[0.2141f,0f,0f,0.9768f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0.175f,-1.72014f,0.0533f],left_rotation:[-0.1732f,0f,0f,0.9849f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0.175f,-2.05654f,0.0545f],left_rotation:[0.253f,0f,0f,0.9675f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
