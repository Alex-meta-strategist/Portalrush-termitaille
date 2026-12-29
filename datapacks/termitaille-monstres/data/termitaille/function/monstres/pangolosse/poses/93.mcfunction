# Pangolosse, animation « relever », pose 9
scoreboard players set @s moteur.pose 94
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-1.34405f,-0.9831f],left_rotation:[0f,0f,0f,-1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.0021f,-1.27075f,-1.6427f],left_rotation:[0.1139f,-0.0033f,0.0009f,-0.9935f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.1801f,-1.64795f,-2.1987f],left_rotation:[-0.0155f,0.2562f,-0.1146f,-0.9597f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.4885f,-1.64085f,-2.9332f],left_rotation:[-0.1995f,0.1227f,-0.157f,-0.9594f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
