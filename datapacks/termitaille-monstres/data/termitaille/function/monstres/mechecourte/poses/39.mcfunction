# Mèchecourte, animation « idle », pose 4
scoreboard players set @s moteur.pose 40
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[-0.5206f,-1.2952f,0.4903f],left_rotation:[-0.5691f,0.0549f,-0.0549f,0.8186f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
