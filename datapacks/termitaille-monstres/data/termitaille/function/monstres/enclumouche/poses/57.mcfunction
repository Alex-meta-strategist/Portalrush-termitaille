# Enclumouche, animation « death », pose 12
scoreboard players set @s moteur.pose 58
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.1047f,-1.05952f,0.9649f],left_rotation:[0.3168f,-0.0419f,-0.125f,0.9393f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.4467f,-0.59242f,1.1469f],left_rotation:[0.1813f,0.1018f,-0.4536f,0.8666f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-1.1048f,0.05158f,0.1774f],left_rotation:[0.0003f,0.0001f,-0.22f,0.9755f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.8964f,-0.04692f,-0.4613f],left_rotation:[0.0003f,0.0001f,-0.22f,0.9755f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[1.1022f,0.05478f,0.1774f],left_rotation:[0.0003f,-0.0001f,0.2214f,0.9752f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.8941f,-0.04442f,-0.4613f],left_rotation:[0.0003f,-0.0001f,0.2214f,0.9752f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.223 ~ #termitaille:transparent run tp @s ~ ~-0.5 ~
