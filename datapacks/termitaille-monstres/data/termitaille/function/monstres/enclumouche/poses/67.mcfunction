# Enclumouche, animation « idle », pose 3
scoreboard players set @s moteur.pose 68
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.2442f,0.04848f,0.1768f],left_rotation:[0f,0f,0.2295f,0.9733f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.915f,0.71918f,-0.4618f],left_rotation:[0f,0f,-0.2468f,0.9691f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.1859f,-0.02592f,0.1768f],left_rotation:[0f,0f,-0.2591f,0.9659f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.8943f,0.66328f,-0.4618f],left_rotation:[0f,0f,0.217f,0.9762f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
