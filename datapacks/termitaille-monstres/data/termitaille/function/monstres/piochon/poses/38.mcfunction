# Piochon, animation « idle », pose 6
scoreboard players set @s moteur.pose 39
scoreboard players add @s moteur.suite 6
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[-0.2882f,-1.35201f,0.3232f],left_rotation:[-0.472f,0.0421f,-0.0475f,0.8793f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
