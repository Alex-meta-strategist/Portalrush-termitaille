# Mèchecourte, animation « walk », pose 7
scoreboard players set @s moteur.pose 85
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.1975f,-1.73165f,0.0717f],left_rotation:[-0.2233f,-0.0011f,0.0279f,0.9743f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.1769f,-2.28615f,0.2733f],left_rotation:[-0.071f,-0.001f,-0.0001f,0.9975f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
