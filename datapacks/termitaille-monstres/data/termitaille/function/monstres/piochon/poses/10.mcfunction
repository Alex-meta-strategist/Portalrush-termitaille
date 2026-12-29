# Piochon, animation « attack », pose 10
scoreboard players set @s moteur.pose 11
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-1.17419f,0.0126f],left_rotation:[0.0349f,0f,0f,0.9994f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.35f,-1.41359f,0.0397f],left_rotation:[-0.1109f,0.0198f,-0.0911f,0.9895f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3637f,-1.49719f,0.3101f],left_rotation:[-0.1769f,0.0212f,-0.0834f,0.9805f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
