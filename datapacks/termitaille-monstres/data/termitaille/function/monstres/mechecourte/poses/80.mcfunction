# Mèchecourte, animation « walk », pose 3
scoreboard players set @s moteur.pose 81
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.44f,-1.03199f,1.1232f],left_rotation:[-0.4121f,0.0464f,-0.0555f,0.9083f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.6027f,-1.59759f,0.1767f],left_rotation:[-0.1312f,-0.0118f,0.0688f,0.9889f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
