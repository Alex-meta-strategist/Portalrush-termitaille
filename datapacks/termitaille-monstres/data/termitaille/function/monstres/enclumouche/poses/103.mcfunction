# Enclumouche, animation « walk », pose 4
scoreboard players set @s moteur.pose 104
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.1983f,0.84495f,0.442f],left_rotation:[0.0957f,0.0429f,-0.4199f,0.9015f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.0197f,0.23305f,-0.3405f],left_rotation:[0.1047f,-0.0021f,0.0075f,0.9945f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.2174f,0.81365f,0.442f],left_rotation:[0.0944f,-0.044f,0.4072f,0.9074f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.0144f,0.20665f,-0.3405f],left_rotation:[0.1043f,0.0008f,-0.0199f,0.9943f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
