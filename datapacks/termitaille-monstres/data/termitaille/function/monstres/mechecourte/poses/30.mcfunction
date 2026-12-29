# Mèchecourte, animation « death », pose 16
scoreboard players set @s moteur.pose 31
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.0019f,-1.82839f,1.2494f],left_rotation:[0.5975f,-0.2701f,-0.2807f,0.7009f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.2125f,-2.22059f,-0.474f],left_rotation:[0.6427f,0f,0f,0.7661f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0.1785f,-1.99909f,0.0527f],left_rotation:[0.4972f,-0.0471f,-0.0116f,0.8663f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0.1979f,-2.05429f,-0.2747f],left_rotation:[0.8274f,-0.0474f,0.0103f,0.5595f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0.2125f,-2.09199f,-0.4395f],left_rotation:[0.6428f,0f,0f,0.7661f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.624 ~ #termitaille:transparent run tp @s ~ ~-0.5 ~
