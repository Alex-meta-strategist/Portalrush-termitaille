# Pangolosse, animation « boule », pose 4
scoreboard players set @s moteur.pose 18
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os24] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,-1.61702f,0f],left_rotation:[-0.1625f,0f,0f,-0.9867f],scale:[1.1088f,1.1088f,1.1088f],right_rotation:[0f,0f,0f,1f]}}
