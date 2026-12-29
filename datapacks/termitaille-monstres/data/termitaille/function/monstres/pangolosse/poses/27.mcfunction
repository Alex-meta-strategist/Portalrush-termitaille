# Pangolosse, animation « boule_entrer », pose 9
scoreboard players set @s moteur.pose 28
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os24] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-1.61692f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.1088f,1.1088f,1.1088f],right_rotation:[0f,0f,0f,1f]}}
