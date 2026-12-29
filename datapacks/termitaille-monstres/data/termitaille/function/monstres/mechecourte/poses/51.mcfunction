# Mèchecourte, animation « lancer », pose 5
scoreboard players set @s moteur.pose 52
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.2314f,-0.31398f,-0.7266f],left_rotation:[-0.8209f,0.0863f,-0.284f,-0.4879f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0617f,-0.19038f,-1.2185f],left_rotation:[-0.9382f,-0.0161f,-0.2964f,-0.1778f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.143f,-1.92168f,0.229f],left_rotation:[0.1026f,-0.1118f,0.0742f,0.9856f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.1705f,-2.08958f,0.2974f],left_rotation:[-0.1099f,0.0007f,-0.0044f,0.9939f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
