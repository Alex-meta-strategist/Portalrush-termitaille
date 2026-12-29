# Piochon, animation « death », pose 5
scoreboard players set @s moteur.pose 18
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0004f,-0.81962f,0.095f],left_rotation:[-0.0395f,-0.0101f,-0.003f,0.9992f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.2663f,-0.40562f,-0.0085f],left_rotation:[-0.3841f,-0.0765f,0.2185f,0.8938f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.263f,-0.40282f,0.0044f],left_rotation:[-0.3783f,0.0612f,-0.205f,0.9006f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3528f,-1.38852f,0.3237f],left_rotation:[-0.4992f,0.1385f,-0.1696f,0.8383f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.064 ~ #termitaille:transparent run tp @s ~ ~-0.5 ~
