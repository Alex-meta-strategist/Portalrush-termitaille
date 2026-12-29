# Enclumouche, animation « chute », pose 33
scoreboard players set @s moteur.pose 45
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.51645f,-0.0625f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.8371f,-0.44695f,0.1768f],left_rotation:[0f,0f,0.4848f,0.8746f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.7149f,-0.25135f,-0.4618f],left_rotation:[0f,0f,0.4848f,0.8746f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.8371f,-0.44695f,0.1768f],left_rotation:[0f,0f,-0.4848f,0.8746f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.7149f,-0.25135f,-0.4618f],left_rotation:[0f,0f,-0.4848f,0.8746f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
