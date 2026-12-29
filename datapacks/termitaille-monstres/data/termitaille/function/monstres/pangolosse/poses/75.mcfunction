# Pangolosse, animation « langue_fouet », pose 3
scoreboard players set @s moteur.pose 76
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0f,-1.31404f,1.3269f],left_rotation:[-0.0774f,0f,0f,0.997f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0f,-1.26724f,2.2798f],left_rotation:[-0.0105f,0f,0f,0.9999f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0f,-1.78604f,2.5262f],left_rotation:[0.1132f,0f,0f,0.9936f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,-1.71614f,2.8243f],left_rotation:[0.0915f,0f,0f,0.9958f],scale:[0.01f,0.01f,0.01f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
