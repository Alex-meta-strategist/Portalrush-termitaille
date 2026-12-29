# Enclumouche, animation « chute », pose 27
scoreboard players set @s moteur.pose 39
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.4276f,-0.23381f,0.9979f],left_rotation:[-0.0416f,-0.0391f,0.3758f,0.9249f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.3452f,-0.07721f,1.0311f],left_rotation:[-0.0134f,-0.0208f,-0.2966f,0.9547f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.2004f,-0.25191f,0.1768f],left_rotation:[0f,0f,-0.019f,0.9998f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.9684f,-0.26081f,-0.4618f],left_rotation:[0f,0f,-0.019f,0.9998f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.2004f,-0.25191f,0.1768f],left_rotation:[0f,0f,0.019f,0.9998f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.9684f,-0.26081f,-0.4618f],left_rotation:[0f,0f,0.019f,0.9998f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
