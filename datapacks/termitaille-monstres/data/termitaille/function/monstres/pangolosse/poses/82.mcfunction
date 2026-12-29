# Pangolosse, animation « langue_fouet », pose 10
scoreboard players set @s moteur.pose 83
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0f,-1.36007f,2.275f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0f,-1.81637f,2.5312f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.0046f,-1.82117f,2.8134f],left_rotation:[0.0471f,-0.0015f,0.0001f,0.9989f],scale:[0.01f,0.01f,0.01f],right_rotation:[0f,0f,0f,1f]}}
