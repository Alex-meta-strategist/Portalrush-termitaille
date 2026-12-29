# Piochon, animation « attack », pose 4
scoreboard players set @s moteur.pose 5
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.1978f,-0.86455f,-0.3258f],left_rotation:[-0.8656f,0.0518f,-0.2645f,-0.4219f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0564f,-0.96095f,-0.5411f],left_rotation:[-0.8317f,0.0715f,-0.2598f,-0.4854f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
