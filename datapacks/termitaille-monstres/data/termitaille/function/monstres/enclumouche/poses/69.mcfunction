# Enclumouche, animation « idle », pose 5
scoreboard players set @s moteur.pose 70
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.3104f,0.1979f,0.1768f],left_rotation:[0f,0f,-0.0555f,0.9985f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.8208f,-0.3438f,-0.4618f],left_rotation:[0f,0f,0.4126f,0.9109f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.276f,0.1045f,0.1768f],left_rotation:[0f,0f,0.0192f,0.9998f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.751f,-0.4016f,-0.4618f],left_rotation:[0f,0f,-0.4455f,0.8953f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
