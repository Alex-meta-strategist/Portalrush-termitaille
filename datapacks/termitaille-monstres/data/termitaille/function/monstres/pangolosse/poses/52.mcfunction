# Pangolosse, animation « etourdi », pose 3
scoreboard players set @s moteur.pose 53
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,-1.45757f,-3.0845f],left_rotation:[0f,-0.2173f,-0.9761f,0f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
