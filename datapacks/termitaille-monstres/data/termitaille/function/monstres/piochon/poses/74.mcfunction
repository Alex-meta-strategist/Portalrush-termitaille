# Piochon, animation « walk », pose 5
scoreboard players set @s moteur.pose 75
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.3487f,-1.53205f,0.1155f],left_rotation:[-0.1473f,-0.0236f,-0.0759f,0.9859f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
