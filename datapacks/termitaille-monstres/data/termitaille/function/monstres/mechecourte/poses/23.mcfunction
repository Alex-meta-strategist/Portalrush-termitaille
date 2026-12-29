# Mèchecourte, animation « death », pose 9
scoreboard players set @s moteur.pose 24
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.0015f,-1.81736f,0.0654f],left_rotation:[0.1317f,-0.001f,-0.0089f,0.9912f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.624 ~ #termitaille:transparent run tp @s ~ ~-0.5 ~
