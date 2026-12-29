# Enclumouche, animation « idle », pose 19
scoreboard players set @s moteur.pose 84
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.1881f,-0.02326f,0.1768f],left_rotation:[0f,0f,0.2582f,0.9661f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.8979f,0.66564f,-0.4618f],left_rotation:[0f,0f,-0.218f,0.976f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.2421f,0.04634f,0.1768f],left_rotation:[0f,0f,-0.2304f,0.9731f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.9115f,0.71724f,-0.4618f],left_rotation:[0f,0f,0.2458f,0.9693f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
