# Pangolosse, animation « boule_entrer », pose 6
scoreboard players set @s moteur.pose 25
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.5625f,-2.52265f,0.5535f],left_rotation:[-0.4838f,0f,0f,0.8752f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.5625f,-2.52265f,0.5535f],left_rotation:[-0.4838f,0f,0f,0.8752f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-1.73615f,-1.1034f],left_rotation:[-0.2746f,0f,0f,0.9616f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-1.83375f,-1.7697f],left_rotation:[-0.086f,0f,0f,0.9963f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-2.07315f,-2.4091f],left_rotation:[0.1056f,0f,0f,0.9944f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-1.94755f,-3.1929f],left_rotation:[0.3025f,0f,0f,0.9532f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.5625f,-1.91515f,-0.7848f],left_rotation:[-0.2902f,0f,0f,0.957f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os20] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.5625f,-1.91515f,-0.7848f],left_rotation:[-0.2902f,0f,0f,0.957f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
