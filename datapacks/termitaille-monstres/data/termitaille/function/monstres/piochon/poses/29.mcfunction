# Piochon, animation « death », pose 17
scoreboard players set @s moteur.pose 30
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.1555f,-1.3281f,0.0004f],left_rotation:[-0.5615f,-0.0292f,0.1002f,-0.8208f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.0361f,-0.8922f,0.0497f],left_rotation:[0.6666f,-0.0288f,-0.0323f,0.7441f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.064 ~ #termitaille:transparent run tp @s ~ ~-0.5 ~
