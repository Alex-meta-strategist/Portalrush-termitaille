# Mèchecourte, animation « idle », pose 9
scoreboard players set @s moteur.pose 45
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[-0.5398f,-1.33295f,1.0528f],left_rotation:[-0.2481f,0.0225f,-0.0663f,0.9662f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[0.5688f,-1.58745f,0.2176f],left_rotation:[-0.1648f,-0.0185f,0.0675f,0.9838f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
