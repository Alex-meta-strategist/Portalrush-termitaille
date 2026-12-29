# Piochon, animation « idle », pose 3
scoreboard players set @s moteur.pose 36
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[-0.3094f,-1.39434f,0.3097f],left_rotation:[-0.4112f,0.0476f,-0.066f,0.9079f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
