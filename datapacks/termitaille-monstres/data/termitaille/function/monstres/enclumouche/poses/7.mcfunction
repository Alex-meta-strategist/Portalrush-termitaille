# Enclumouche, animation « bite », pose 7
scoreboard players set @s moteur.pose 8
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.4119f,0.14928f,1.4232f],left_rotation:[0.208f,0.0495f,0.3952f,0.8934f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.4119f,0.14928f,1.4232f],left_rotation:[0.208f,-0.0495f,-0.3952f,0.8934f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.1323f,0.61218f,0.5825f],left_rotation:[0.0517f,0.0223f,-0.2905f,0.9552f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.9146f,0.54608f,-0.0742f],left_rotation:[0.0517f,0.0223f,-0.2905f,0.9552f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.1323f,0.61218f,0.5825f],left_rotation:[0.0517f,-0.0223f,0.2905f,0.9552f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.9146f,0.54608f,-0.0742f],left_rotation:[0.0517f,-0.0223f,0.2905f,0.9552f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
