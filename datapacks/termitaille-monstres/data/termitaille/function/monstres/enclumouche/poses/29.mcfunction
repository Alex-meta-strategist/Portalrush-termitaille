# Enclumouche, animation « chute », pose 18
scoreboard players set @s moteur.pose 30
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,1.062f,1.0402f],left_rotation:[0.2251f,0f,0f,0.9743f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.7523f,1.0237f,0.3546f],left_rotation:[-0.0658f,0.0962f,0.5295f,0.8402f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.6532f,1.1637f,-0.1929f],left_rotation:[-0.1104f,0.177f,0.5404f,0.8152f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.7523f,1.0237f,0.3546f],left_rotation:[-0.0658f,-0.0962f,-0.5295f,0.8402f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.6532f,1.1637f,-0.1929f],left_rotation:[-0.1104f,-0.177f,-0.5404f,0.8152f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
