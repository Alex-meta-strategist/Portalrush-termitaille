# Enclumouche, animation « chute », pose 20
scoreboard players set @s moteur.pose 32
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3451f,1.68522f,1.0865f],left_rotation:[0.0292f,-0.1073f,0.2287f,0.9671f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.3451f,1.68522f,1.0865f],left_rotation:[0.0292f,0.1073f,-0.2287f,0.9671f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.6961f,1.03792f,0.5382f],left_rotation:[-0.1146f,0.1828f,0.5407f,0.8131f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.6961f,1.03792f,0.5382f],left_rotation:[-0.1146f,-0.1828f,-0.5407f,0.8131f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
