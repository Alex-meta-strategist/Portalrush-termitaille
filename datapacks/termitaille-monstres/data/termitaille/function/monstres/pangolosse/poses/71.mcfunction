# Pangolosse, animation « idle », pose 9
scoreboard players set @s moteur.pose 72
scoreboard players add @s moteur.suite 8
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.0912f,-1.83448f,2.5305f],left_rotation:[-0.0031f,-0.0364f,-0.0173f,0.9992f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.1102f,-1.78248f,2.8147f],left_rotation:[-0.0031f,-0.0364f,-0.0173f,0.9992f],scale:[0.01f,0.01f,0.01f],right_rotation:[0f,0f,0f,1f]}}
