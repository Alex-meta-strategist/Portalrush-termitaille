# Piochon, animation « run », pose 3
scoreboard players set @s moteur.pose 46
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.3613f,-0.40364f,0.3503f],left_rotation:[-0.1369f,-0.0585f,0.3165f,0.9368f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3068f,-1.27994f,-0.232f],left_rotation:[0.458f,-0.0531f,-0.0513f,0.8859f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3476f,-1.53104f,-0.1285f],left_rotation:[0.2301f,-0.0391f,-0.0626f,0.9704f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.2431f,-1.27014f,0.414f],left_rotation:[-0.7153f,-0.1088f,-0.0105f,0.6902f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-0.1513f,-1.54124f,0.0537f],left_rotation:[-0.2755f,-0.0213f,0.0377f,0.9603f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
