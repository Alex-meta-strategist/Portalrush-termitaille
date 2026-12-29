# Pangolosse, animation « etourdi », pose 9
scoreboard players set @s moteur.pose 59
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.5625f,-0.81071f,0.2585f],left_rotation:[0f,-0.0059f,-1f,0f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os21] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.5625f,-1.05691f,-1.0543f],left_rotation:[0f,-0.681f,-0.7323f,0f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.5625f,-0.81321f,-1.3221f],left_rotation:[0f,-0.0131f,-0.9999f,0f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
