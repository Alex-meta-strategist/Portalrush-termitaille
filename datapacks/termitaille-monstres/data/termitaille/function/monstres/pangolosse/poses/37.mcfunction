# Pangolosse, animation « death », pose 8
scoreboard players set @s moteur.pose 38
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.0272f,-2.12282f,2.1636f],left_rotation:[0.1125f,-0.0593f,0.1359f,0.9825f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.0789f,-2.61352f,2.3183f],left_rotation:[0.1125f,-0.0593f,0.1359f,0.9825f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.0401f,-2.63452f,2.6044f],left_rotation:[0.1125f,-0.0593f,0.1359f,0.9825f],scale:[0.01f,0.01f,0.01f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-3.128 ~ #termitaille:transparent run tp @s ~ ~-0.5 ~
