# Piochon, animation « walk », pose 9
scoreboard players set @s moteur.pose 79
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3336f,-1.40341f,0.1321f],left_rotation:[-0.2338f,0.0439f,-0.0626f,0.9693f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.2786f,-1.16671f,0.034f],left_rotation:[0.1189f,0.0053f,0.0696f,0.9904f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.3131f,-1.40471f,0.0662f],left_rotation:[-0.1847f,-0.0161f,0.0685f,0.9803f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.131f,-1.57781f,0.0747f],left_rotation:[0.4617f,0.0036f,0.0332f,0.8864f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.1361f,-1.65161f,0.0675f],left_rotation:[-0.0096f,0.0011f,-0.0004f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
