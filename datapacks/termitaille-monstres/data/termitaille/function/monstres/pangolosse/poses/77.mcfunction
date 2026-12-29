# Pangolosse, animation « langue_fouet », pose 5
scoreboard players set @s moteur.pose 78
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-1.82162f,2.9481f],left_rotation:[0.1078f,0f,0f,0.9942f],scale:[0.37f,0.37f,0.37f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
