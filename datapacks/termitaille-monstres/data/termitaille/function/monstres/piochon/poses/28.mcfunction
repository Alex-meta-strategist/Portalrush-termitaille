# Piochon, animation « death », pose 16
scoreboard players set @s moteur.pose 29
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-0.0799f,-1.32301f,0.7616f],left_rotation:[0.5823f,-0.2635f,-0.2765f,0.7177f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-0.2611f,-1.05741f,1.187f],left_rotation:[0.3709f,-0.3722f,-0.1574f,0.8361f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0.1497f,-1.45441f,1.2198f],left_rotation:[0.5009f,-0.0498f,-0.4422f,0.7424f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-0.175f,-1.32301f,-0.1924f],left_rotation:[0.6427f,0f,0f,0.7661f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0.175f,-1.32301f,-0.2251f],left_rotation:[0.6428f,0f,0.0001f,0.766f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.064 ~ #termitaille:transparent run tp @s ~ ~-0.5 ~
