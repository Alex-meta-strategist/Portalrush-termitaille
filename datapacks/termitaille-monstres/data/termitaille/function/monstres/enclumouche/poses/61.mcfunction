# Enclumouche, animation « death », pose 16
scoreboard players set @s moteur.pose 62
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.1117f,-1.06218f,0.9596f],left_rotation:[0.3224f,-0.0453f,-0.1316f,0.9363f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-1.1001f,0.05962f,0.1768f],left_rotation:[0f,0f,-0.225f,0.9744f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.8928f,-0.04148f,-0.4618f],left_rotation:[0f,0f,-0.225f,0.9744f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[1.1001f,0.05962f,0.1768f],left_rotation:[0f,0f,0.225f,0.9744f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.8928f,-0.04148f,-0.4618f],left_rotation:[0f,0f,0.225f,0.9744f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.223 ~ #termitaille:transparent run tp @s ~ ~-0.5 ~
