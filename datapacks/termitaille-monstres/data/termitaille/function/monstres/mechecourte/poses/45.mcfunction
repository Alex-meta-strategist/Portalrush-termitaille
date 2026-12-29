# Mèchecourte, animation « idle », pose 10
scoreboard players set @s moteur.pose 46
scoreboard players add @s moteur.suite 12
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[-0.5301f,-1.30724f,0.4716f],left_rotation:[-0.5632f,0.044f,-0.0548f,0.8233f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
