# Enclumouche, animation « death », pose 13
scoreboard players set @s moteur.pose 59
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.0001f,-1.07881f,-0.0626f],left_rotation:[0.0001f,0f,0.0002f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.3069f,-0.39801f,1.1489f],left_rotation:[0.1448f,-0.1481f,0.1307f,0.9695f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.7761f,-1.12001f,-0.4516f],left_rotation:[0.0651f,-0.0524f,-0.6267f,0.7748f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.772f,-1.11841f,-0.1199f],left_rotation:[0.1135f,0.0916f,0.6225f,0.7689f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.7763f,-1.11931f,-0.4516f],left_rotation:[0.065f,0.0525f,0.6271f,0.7745f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.223 ~ #termitaille:transparent run tp @s ~ ~-0.5 ~
