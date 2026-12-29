# Enclumouche, animation « walk », pose 10
scoreboard players set @s moteur.pose 110
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.2149f,0.81861f,0.442f],left_rotation:[0.0944f,0.0437f,-0.4088f,0.9067f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.0125f,0.21081f,-0.3405f],left_rotation:[0.1043f,-0.001f,0.0178f,0.9944f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.201f,0.84031f,0.442f],left_rotation:[0.0958f,-0.0432f,0.4182f,0.9022f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.0217f,0.22911f,-0.3405f],left_rotation:[0.1048f,0.0019f,-0.0096f,0.9944f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
