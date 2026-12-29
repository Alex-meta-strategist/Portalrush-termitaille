# Pangolosse, animation « death », pose 18
scoreboard players set @s moteur.pose 48
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.4386f,-1.80992f,-3.1032f],left_rotation:[0.0115f,-0.0829f,0.7083f,0.7009f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-3.128 ~ #termitaille:transparent run tp @s ~ ~-0.5 ~
