# Piochon, animation « walk », pose 4
scoreboard players set @s moteur.pose 74
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.32f,-1.42496f,-0.0964f],left_rotation:[0.0952f,-0.0415f,-0.0696f,0.9922f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.2887f,-1.37226f,0.2799f],left_rotation:[-0.4962f,-0.0935f,0.0307f,0.8626f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.1315f,-1.62046f,0.1417f],left_rotation:[0.0195f,0.0467f,-0.03f,0.9983f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.1383f,-1.72646f,0.2018f],left_rotation:[-0.0805f,-0.002f,-0.0004f,0.9968f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
