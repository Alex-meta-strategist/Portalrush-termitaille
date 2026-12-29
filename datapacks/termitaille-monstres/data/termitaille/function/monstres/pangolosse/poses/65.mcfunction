# Pangolosse, animation « idle », pose 3
scoreboard players set @s moteur.pose 66
scoreboard players add @s moteur.suite 8
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[-0.0272f,-1.32464f,2.2772f],left_rotation:[-0.0134f,-0.0069f,0.0175f,0.9997f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[-0.0151f,-1.77364f,2.5459f],left_rotation:[-0.0134f,-0.0069f,0.0175f,0.9997f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[-0.0209f,-1.71624f,2.8296f],left_rotation:[-0.0134f,-0.0069f,0.0175f,0.9997f],scale:[0.01f,0.01f,0.01f],right_rotation:[0f,0f,0f,1f]}}
