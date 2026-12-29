# Enclumouche, animation « death », pose 4
scoreboard players set @s moteur.pose 50
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0369f,0.8404f,0.2228f],left_rotation:[-0.5155f,0.0046f,0.0151f,0.8567f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.4863f,0.6528f,0.2069f],left_rotation:[-0.5901f,0.0967f,-0.2841f,0.7495f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.223 ~ #termitaille:transparent run tp @s ~ ~-0.5 ~
