# Pangolosse, animation « death », pose 15
scoreboard players set @s moteur.pose 45
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.4464f,-1.78315f,-3.1063f],left_rotation:[0.0433f,-0.0826f,0.7095f,0.6985f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-3.128 ~ #termitaille:transparent run tp @s ~ ~-0.5 ~
