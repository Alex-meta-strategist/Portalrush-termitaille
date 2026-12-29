# Piochon, animation « spawn », pose 4
scoreboard players set @s moteur.pose 54
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.2253f,-0.22406f,0.2203f],left_rotation:[-0.1235f,-0.0393f,0.0854f,0.9879f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.2253f,-0.22406f,0.2203f],left_rotation:[-0.1235f,0.0393f,-0.0854f,0.9879f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
