# Enclumouche, animation « run », pose 4
scoreboard players set @s moteur.pose 94
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.1812f,0.81185f,0.638f],left_rotation:[0.1547f,0.0816f,-0.4439f,0.8788f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.0121f,0.24765f,-0.2483f],left_rotation:[0.1743f,0.001f,0.0154f,0.9846f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.2068f,0.86015f,0.638f],left_rotation:[0.1539f,-0.0777f,0.4595f,0.8713f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.0423f,0.28905f,-0.2483f],left_rotation:[0.1729f,0.0027f,0.0056f,0.9849f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
