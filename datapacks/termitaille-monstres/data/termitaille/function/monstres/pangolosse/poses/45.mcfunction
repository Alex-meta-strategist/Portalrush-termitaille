# Pangolosse, animation « death », pose 16
scoreboard players set @s moteur.pose 46
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0.1577f,-1.86134f,-2.3268f],left_rotation:[-0.025f,-0.0123f,0.7051f,0.7085f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-3.128 ~ #termitaille:transparent run tp @s ~ ~-0.5 ~
