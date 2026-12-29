# Pangolosse, animation « langue_fouet », pose 8
scoreboard players set @s moteur.pose 81
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.2941f,-1.47749f,2.2135f],left_rotation:[0.0172f,-0.1545f,-0.0127f,0.9878f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3736f,-2.02919f,2.4073f],left_rotation:[0.1804f,-0.1545f,0.0132f,0.9713f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.5556f,-2.33199f,3.2618f],left_rotation:[0.1839f,-0.1318f,0.0113f,0.974f],scale:[1.72f,1.72f,1.72f],right_rotation:[0f,0f,0f,1f]}}
