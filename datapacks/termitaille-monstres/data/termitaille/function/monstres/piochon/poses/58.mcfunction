# Piochon, animation « spawn », pose 9
scoreboard players set @s moteur.pose 59
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.2824f,-0.32261f,0.1868f],left_rotation:[-0.1956f,-0.0488f,0.2223f,0.9539f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.2824f,-0.32261f,0.1868f],left_rotation:[-0.1956f,0.0488f,-0.2223f,0.9539f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-1.33311f,-0.4103f],left_rotation:[0.092f,0f,0f,0.9958f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
