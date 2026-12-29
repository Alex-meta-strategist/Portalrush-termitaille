# Pangolosse, animation « death », pose 6
scoreboard players set @s moteur.pose 36
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.007f,-1.80474f,1.2501f],left_rotation:[0.2274f,-0.0684f,0.0664f,0.9691f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.2791f,-2.14284f,2.0582f],left_rotation:[0.1422f,-0.1356f,0.0237f,0.9802f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3065f,-2.65354f,2.1707f],left_rotation:[0.1422f,-0.1356f,0.0237f,0.9802f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3846f,-2.68694f,2.4477f],left_rotation:[0.1422f,-0.1356f,0.0237f,0.9802f],scale:[0.01f,0.01f,0.01f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-3.128 ~ #termitaille:transparent run tp @s ~ ~-0.5 ~
