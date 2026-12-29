# Piochon, animation « walk », pose 8
scoreboard players set @s moteur.pose 78
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.3192f,-1.37522f,0.3537f],left_rotation:[-0.4454f,0.0545f,-0.0519f,0.8922f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
