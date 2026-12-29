# Piochon, animation « spawn », pose 5
scoreboard players set @s moteur.pose 55
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.3f,-0.26495f,0.1765f],left_rotation:[-0.2182f,-0.0518f,0.2658f,0.9376f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.3f,-0.26495f,0.1765f],left_rotation:[-0.2182f,0.0518f,-0.2658f,0.9376f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0f,-1.24655f,-0.4086f],left_rotation:[0.1203f,0f,0f,0.9927f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
