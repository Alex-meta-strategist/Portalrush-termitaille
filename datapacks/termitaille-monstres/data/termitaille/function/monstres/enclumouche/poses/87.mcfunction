# Enclumouche, animation « idle », pose 23
scoreboard players set @s moteur.pose 88
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.217f,0.01598f,0.1768f],left_rotation:[0f,0f,0.2427f,0.9701f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.9076f,0.69558f,-0.4618f],left_rotation:[0f,0f,-0.2337f,0.9723f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.2142f,0.00728f,0.1768f],left_rotation:[0f,0f,-0.246f,0.9693f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.9026f,0.68808f,-0.4618f],left_rotation:[0f,0f,0.2301f,0.9732f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
