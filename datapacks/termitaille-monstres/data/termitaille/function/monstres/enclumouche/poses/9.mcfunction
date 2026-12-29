# Enclumouche, animation « bite », pose 9
scoreboard players set @s moteur.pose 10
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.9604f,-0.5009f,0.1622f],left_rotation:[0.0016f,-0.0085f,0.467f,0.8842f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.8041f,-0.2859f,-0.4697f],left_rotation:[0.0016f,-0.0085f,0.467f,0.8842f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.9604f,-0.5009f,0.1622f],left_rotation:[0.0016f,0.0085f,-0.467f,0.8842f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.8041f,-0.2859f,-0.4697f],left_rotation:[0.0016f,0.0085f,-0.467f,0.8842f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
