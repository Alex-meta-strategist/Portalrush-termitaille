# Pangolosse, animation « walk », pose 4
scoreboard players set @s moteur.pose 107
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.5633f,-2.41072f,0.5214f],left_rotation:[0.2558f,-0.0006f,0f,0.9667f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.615f,-1.80522f,0.6342f],left_rotation:[0.2148f,0.0277f,-0.0453f,0.9752f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.5641f,-2.43952f,0.593f],left_rotation:[-0.2482f,0.0448f,-0.0285f,0.9672f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0906f,-1.69682f,-3.0023f],left_rotation:[0.0024f,-0.3669f,0.0384f,0.9295f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.5617f,-2.73432f,-0.2785f],left_rotation:[-0.0956f,0.0003f,-0.0002f,0.9954f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
