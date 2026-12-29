# Piochon, animation « idle », pose 7
scoreboard players set @s moteur.pose 40
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[-0.294f,-0.3329f,0.1751f],left_rotation:[-0.1955f,-0.1027f,0.2036f,0.9538f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
