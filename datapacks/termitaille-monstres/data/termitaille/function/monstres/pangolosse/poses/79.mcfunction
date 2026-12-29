# Pangolosse, animation « langue_fouet », pose 7
scoreboard players set @s moteur.pose 80
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.0369f,-1.4008f,1.2831f],left_rotation:[0.0983f,-0.0825f,0.0083f,0.9917f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.2447f,-1.4867f,2.2299f],left_rotation:[0.0179f,-0.1278f,-0.0112f,0.9916f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3113f,-2.0432f,2.4263f],left_rotation:[0.1898f,-0.1278f,0.0112f,0.9734f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.3744f,-2.3763f,3.3478f],left_rotation:[0.1905f,-0.0862f,0.0075f,0.9779f],scale:[1.8767f,1.8767f,1.8767f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s rotated ~ 0 run function termitaille:monstres/pangolosse/coup/langue_fouet_12
