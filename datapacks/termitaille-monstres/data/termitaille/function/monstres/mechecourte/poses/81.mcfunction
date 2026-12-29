# Mèchecourte, animation « walk », pose 4
scoreboard players set @s moteur.pose 82
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.572f,-1.46278f,0.2581f],left_rotation:[-0.404f,-0.0022f,-0.0807f,0.9112f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.48f,-1.01318f,0.1929f],left_rotation:[-0.1758f,-0.0686f,0.0607f,0.9802f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.1498f,-1.65868f,0.1527f],left_rotation:[-0.5118f,0.0434f,-0.0143f,0.8579f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.1645f,-1.89188f,0.2306f],left_rotation:[0.3577f,-0.001f,-0.0368f,0.9331f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.1759f,-2.13798f,0.2459f],left_rotation:[-0.0414f,-0.001f,-0.0005f,0.9991f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
