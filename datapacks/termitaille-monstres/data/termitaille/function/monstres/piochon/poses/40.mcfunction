# Piochon, animation « idle », pose 8
scoreboard players set @s moteur.pose 41
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[-0.0165f,-0.77829f,0.1885f],left_rotation:[0.0181f,-0.0564f,-0.0038f,0.9982f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
