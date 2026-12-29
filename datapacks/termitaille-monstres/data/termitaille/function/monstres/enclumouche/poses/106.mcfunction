# Enclumouche, animation « walk », pose 7
scoreboard players set @s moteur.pose 107
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.2f,0.79008f,0.442f],left_rotation:[0.0948f,0.0451f,-0.3995f,0.9107f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.9953f,0.18678f,-0.3405f],left_rotation:[0.1048f,0.0003f,0.0301f,0.994f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.2148f,0.86818f,0.442f],left_rotation:[0.0953f,-0.0418f,0.4275f,0.898f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.0379f,0.25258f,-0.3405f],left_rotation:[0.1042f,0.0032f,0.0027f,0.9945f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
