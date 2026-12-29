# Pangolosse, animation « langue_fouet », pose 9
scoreboard players set @s moteur.pose 82
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.0069f,-1.34278f,1.3195f],left_rotation:[-0.0234f,0.0156f,-0.0017f,0.9996f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0711f,-1.32608f,2.2977f],left_rotation:[-0.0051f,0.0375f,0.0051f,0.9993f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0908f,-1.79268f,2.5663f],left_rotation:[0.0146f,0.0373f,-0.004f,0.9992f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.06f,-1.87838f,2.8942f],left_rotation:[0.0711f,-0.0188f,0.0011f,0.9973f],scale:[0.25f,0.25f,0.25f],right_rotation:[0f,0f,0f,1f]}}
