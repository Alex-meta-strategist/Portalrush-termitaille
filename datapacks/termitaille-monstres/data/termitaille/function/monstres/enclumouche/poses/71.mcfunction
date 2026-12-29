# Enclumouche, animation « idle », pose 7
scoreboard players set @s moteur.pose 72
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.2429f,0.04432f,0.1768f],left_rotation:[0f,0f,0.2311f,0.9729f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.9126f,0.71562f,-0.4618f],left_rotation:[0f,0f,-0.245f,0.9695f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.1874f,-0.02148f,0.1768f],left_rotation:[0f,0f,-0.2575f,0.9663f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.8969f,0.66702f,-0.4618f],left_rotation:[0f,0f,0.2187f,0.9758f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
