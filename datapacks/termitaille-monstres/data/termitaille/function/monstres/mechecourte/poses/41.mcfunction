# Mèchecourte, animation « idle », pose 6
scoreboard players set @s moteur.pose 42
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[-0.4719f,-1.13978f,1.0852f],left_rotation:[-0.3344f,0.0371f,-0.0561f,0.94f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[0.5843f,-1.53108f,0.2641f],left_rotation:[-0.2434f,-0.0063f,0.0665f,0.9676f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
