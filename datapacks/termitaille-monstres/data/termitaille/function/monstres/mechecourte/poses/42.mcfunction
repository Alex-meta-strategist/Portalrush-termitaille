# Mèchecourte, animation « idle », pose 7
scoreboard players set @s moteur.pose 43
scoreboard players add @s moteur.suite 8
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[-0.4894f,-1.22367f,0.5016f],left_rotation:[-0.6308f,0.0509f,-0.0389f,0.7733f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
