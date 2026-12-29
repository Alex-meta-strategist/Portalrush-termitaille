# Mèchecourte, animation « walk », pose 9
scoreboard players set @s moteur.pose 87
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-0.541f,-1.24543f,0.5537f],left_rotation:[-0.6192f,0.0589f,-0.0437f,0.7818f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.6228f,-1.55633f,0.9379f],left_rotation:[-0.1461f,-0.0017f,-0.0698f,0.9868f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.534f,-1.52743f,0.3516f],left_rotation:[-0.2958f,-0.0351f,0.0634f,0.9525f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.1834f,-1.97863f,-0.0272f],left_rotation:[0.6935f,0.0457f,0.0175f,0.7188f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.1784f,-2.01443f,0.0296f],left_rotation:[0.0586f,-0.0008f,0.0008f,0.9983f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
