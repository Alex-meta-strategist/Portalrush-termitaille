# Piochon, animation « walk », pose 3
scoreboard players set @s moteur.pose 73
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.3072f,-1.38087f,0.3082f],left_rotation:[-0.4291f,0.0355f,-0.0615f,0.9005f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
