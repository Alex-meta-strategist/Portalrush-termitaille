# Enclumouche, animation « idle », pose 13
scoreboard players set @s moteur.pose 78
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.2808f,0.12538f,0.1768f],left_rotation:[0f,0f,-0.027f,0.9996f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.7657f,-0.38992f,-0.4618f],left_rotation:[0f,0f,0.4386f,0.8987f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.3068f,0.17778f,0.1768f],left_rotation:[0f,0f,0.0477f,0.9989f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.8069f,-0.35532f,-0.4618f],left_rotation:[0f,0f,-0.4195f,0.9078f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
