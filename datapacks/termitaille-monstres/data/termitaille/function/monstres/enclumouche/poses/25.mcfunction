# Enclumouche, animation « chute », pose 14
scoreboard players set @s moteur.pose 26
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,1.19116f,1.0619f],left_rotation:[0.1724f,0f,0f,0.985f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.7388f,0.89536f,0.2157f],left_rotation:[-0.0205f,0.0229f,0.5929f,0.8047f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.6463f,1.11176f,-0.4419f],left_rotation:[-0.0205f,0.0229f,0.5929f,0.8047f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.7388f,0.89536f,0.2157f],left_rotation:[-0.0205f,-0.0229f,-0.5929f,0.8047f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.6463f,1.11176f,-0.4419f],left_rotation:[-0.0205f,-0.0229f,-0.5929f,0.8047f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s rotated ~ 0 run function termitaille:monstres/enclumouche/coup/chute_14
