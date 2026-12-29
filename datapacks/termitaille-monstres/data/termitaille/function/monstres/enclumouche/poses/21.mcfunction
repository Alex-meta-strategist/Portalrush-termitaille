# Enclumouche, animation « chute », pose 10
scoreboard players set @s moteur.pose 22
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.2955f,1.96132f,0.0185f],left_rotation:[-0.0844f,-0.0174f,-0.2266f,0.9702f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.0332f,1.74662f,-0.5944f],left_rotation:[-0.0844f,-0.0174f,-0.2266f,0.9702f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.2955f,1.96132f,0.0185f],left_rotation:[-0.0844f,0.0174f,0.2266f,0.9702f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.0332f,1.74662f,-0.5944f],left_rotation:[-0.0844f,0.0174f,0.2266f,0.9702f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s rotated ~ 0 run function termitaille:monstres/enclumouche/coup/chute_10
