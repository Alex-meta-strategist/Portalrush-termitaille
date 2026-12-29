# Enclumouche, animation « death », pose 11
scoreboard players set @s moteur.pose 57
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.0025f,-1.09023f,-0.0612f],left_rotation:[-0.0029f,-0.0001f,-0.0058f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.3323f,-0.53353f,1.0645f],left_rotation:[0.0011f,0.1425f,-0.2202f,0.965f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.065f,0.14187f,0.1684f],left_rotation:[-0.0065f,-0.0006f,-0.279f,0.9603f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.7654f,-1.12273f,0.2815f],left_rotation:[0.1554f,-0.1251f,-0.6125f,0.7649f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.7738f,-1.12593f,-0.1151f],left_rotation:[0.1088f,-0.0881f,-0.6189f,0.7729f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.7615f,-1.13103f,0.2815f],left_rotation:[0.1557f,0.1246f,0.6083f,0.7683f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.223 ~ #termitaille:transparent run tp @s ~ ~-0.5 ~
