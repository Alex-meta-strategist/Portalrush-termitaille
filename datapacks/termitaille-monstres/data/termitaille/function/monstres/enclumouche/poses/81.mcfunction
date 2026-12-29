# Enclumouche, animation « idle », pose 17
scoreboard players set @s moteur.pose 82
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.275f,0.10882f,0.1768f],left_rotation:[0f,0f,-0.021f,0.9998f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.7504f,-0.39838f,-0.4618f],left_rotation:[0f,0f,0.4439f,0.8961f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.3117f,0.19382f,0.1768f],left_rotation:[0f,0f,0.0538f,0.9986f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.8216f,-0.34678f,-0.4618f],left_rotation:[0f,0f,-0.4142f,0.9102f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
