# Enclumouche, animation « walk », pose 13
scoreboard players set @s moteur.pose 101
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.1026f,-0.45616f,1.1396f],left_rotation:[0.0445f,-0.054f,-0.0267f,0.9972f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.2112f,0.87084f,0.442f],left_rotation:[0.0954f,0.0417f,-0.4285f,0.8975f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.0362f,0.25494f,-0.3405f],left_rotation:[0.1042f,-0.0033f,-0.0038f,0.9945f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.2034f,0.78734f,0.442f],left_rotation:[0.0947f,-0.0452f,0.3984f,0.9112f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.9968f,0.18454f,-0.3405f],left_rotation:[0.1048f,-0.0004f,-0.0312f,0.994f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
