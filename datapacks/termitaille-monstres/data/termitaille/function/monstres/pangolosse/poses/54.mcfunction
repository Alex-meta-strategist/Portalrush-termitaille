# Pangolosse, animation « etourdi », pose 5
scoreboard players set @s moteur.pose 55
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0f,-1.08425f,-3.0055f],left_rotation:[0f,-0.0816f,-0.9967f,0f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
