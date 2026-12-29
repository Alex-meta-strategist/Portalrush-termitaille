# Enclumouche, animation « idle », pose 11
scoreboard players set @s moteur.pose 76
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.2145f,0.00606f,0.1768f],left_rotation:[0f,0f,0.2464f,0.9692f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.9033f,0.68716f,-0.4618f],left_rotation:[0f,0f,-0.2296f,0.9733f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.2167f,0.01696f,0.1768f],left_rotation:[0f,0f,-0.2422f,0.9702f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.9069f,0.69626f,-0.4618f],left_rotation:[0f,0f,0.2342f,0.9722f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
