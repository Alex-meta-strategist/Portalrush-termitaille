# Pangolosse, animation « langue_fouet », pose 6
scoreboard players set @s moteur.pose 79
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0008f,-1.44921f,1.2618f],left_rotation:[0.1949f,-0.0017f,0.0002f,0.9808f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0065f,-1.60021f,2.2332f],left_rotation:[0.0318f,-0.0034f,-0.0003f,0.9995f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0082f,-2.17751f,2.4135f],left_rotation:[0.2317f,-0.0034f,0.0003f,0.9728f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.01f,-2.39591f,3.4217f],left_rotation:[0.1908f,-0.0022f,0.0002f,0.9816f],scale:[2f,2f,2f],right_rotation:[0f,0f,0f,1f]}}
