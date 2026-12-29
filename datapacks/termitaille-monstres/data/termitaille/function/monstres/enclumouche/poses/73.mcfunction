# Enclumouche, animation « idle », pose 9
scoreboard players set @s moteur.pose 74
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.2991f,0.16804f,0.1768f],left_rotation:[0f,0f,-0.0435f,0.9991f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.8012f,-0.36396f,-0.4618f],left_rotation:[0f,0f,0.4237f,0.9058f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.2888f,0.13494f,0.1768f],left_rotation:[0f,0f,0.0312f,0.9995f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.7716f,-0.38126f,-0.4618f],left_rotation:[0f,0f,-0.4344f,0.9007f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
