# Mèchecourte, animation « lancer », pose 13
scoreboard players set @s moteur.pose 60
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.003f,-0.5098f,0.0681f],left_rotation:[0.0087f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.175f,-1.7203f,0.0533f],left_rotation:[-0.1732f,0f,0f,0.9849f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.175f,-2.0567f,0.0545f],left_rotation:[0.253f,0f,0f,0.9675f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
