# Mèchecourte, animation « lancer », pose 4
scoreboard players set @s moteur.pose 51
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0038f,-0.08879f,-1.1597f],left_rotation:[-0.9478f,-0.0362f,-0.2943f,-0.1174f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
