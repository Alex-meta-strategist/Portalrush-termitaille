# Pangolosse, animation « etourdi », pose 6
scoreboard players set @s moteur.pose 56
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.5625f,-0.74234f,0.7552f],left_rotation:[0f,0.287f,-0.9579f,0f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.5625f,-0.59964f,1.3035f],left_rotation:[0f,0.1352f,-0.9908f,0f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os21] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.5625f,-0.95964f,-0.6632f],left_rotation:[0f,-0.4369f,-0.8995f,0f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.5625f,-0.61294f,-0.7486f],left_rotation:[0f,0.2801f,-0.96f,0f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.5625f,-0.42454f,-0.2884f],left_rotation:[0f,0.1868f,-0.9824f,0f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
