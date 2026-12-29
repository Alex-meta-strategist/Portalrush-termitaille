# Mèchecourte, animation « idle », pose 3
scoreboard players set @s moteur.pose 39
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[-0.5275f,-1.32541f,1.0618f],left_rotation:[-0.2502f,0.0287f,-0.0685f,0.9653f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[0.5797f,-1.58121f,0.2228f],left_rotation:[-0.1712f,-0.0156f,0.0715f,0.9825f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
