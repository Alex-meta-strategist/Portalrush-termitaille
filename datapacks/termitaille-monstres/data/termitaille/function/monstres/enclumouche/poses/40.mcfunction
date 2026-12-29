# Enclumouche, animation « chute », pose 29
scoreboard players set @s moteur.pose 41
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,-0.83579f,-0.0625f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.2516f,0.11491f,0.9308f],left_rotation:[-0.166f,-0.0094f,-0.1723f,0.9709f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.8172f,-0.90189f,0.1768f],left_rotation:[0f,0f,0.5272f,0.8497f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.8172f,-0.90189f,0.1768f],left_rotation:[0f,0f,-0.5272f,0.8497f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
