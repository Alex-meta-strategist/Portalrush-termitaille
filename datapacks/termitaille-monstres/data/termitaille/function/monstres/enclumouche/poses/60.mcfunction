# Enclumouche, animation « death », pose 15
scoreboard players set @s moteur.pose 61
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-0.7621f,-1.11649f,0.2752f],left_rotation:[0.1616f,-0.1308f,-0.6156f,0.7602f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-0.7718f,-1.11859f,-0.12f],left_rotation:[0.1135f,-0.0919f,-0.6226f,0.7688f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0.7621f,-1.11649f,0.2752f],left_rotation:[0.1616f,0.1308f,0.6156f,0.7602f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.223 ~ #termitaille:transparent run tp @s ~ ~-0.5 ~
