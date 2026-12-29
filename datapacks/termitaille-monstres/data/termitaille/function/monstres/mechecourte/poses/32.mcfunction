# Mèchecourte, animation « death », pose 18
scoreboard players set @s moteur.pose 33
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.0073f,-1.79567f,1.2453f],left_rotation:[0.5823f,-0.2635f,-0.2765f,0.7177f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.624 ~ #termitaille:transparent run tp @s ~ ~-0.5 ~
