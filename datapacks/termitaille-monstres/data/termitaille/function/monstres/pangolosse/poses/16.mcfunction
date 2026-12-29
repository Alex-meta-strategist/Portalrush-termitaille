# Pangolosse, animation « boule », pose 3
scoreboard players set @s moteur.pose 17
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os24] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,-1.61703f,0f],left_rotation:[0.5828f,0f,0f,-0.8126f],scale:[1.1088f,1.1088f,1.1088f],right_rotation:[0f,0f,0f,1f]}}
