# Pangolosse, animation « relever », pose 10
scoreboard players set @s moteur.pose 95
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.1293f,-1.68014f,-2.2225f],left_rotation:[0.1504f,0.1969f,-0.0793f,-0.9656f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.4946f,-1.90614f,-2.8713f],left_rotation:[-0.0583f,0.2348f,-0.1223f,-0.9626f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
