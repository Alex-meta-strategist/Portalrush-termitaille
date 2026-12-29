# Mèchecourte, animation « death », pose 5
scoreboard players set @s moteur.pose 20
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0035f,-0.6236f,-0.1995f],left_rotation:[-0.1418f,-0.0124f,0.0031f,0.9898f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.5625f,-1.1775f,0.4687f],left_rotation:[-0.7042f,0.1915f,-0.1433f,0.6685f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.4461f,-0.9882f,1.0105f],left_rotation:[-0.4331f,0.1309f,-0.2002f,0.869f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.8367f,-1.4196f,0.2641f],left_rotation:[-0.3866f,-0.0445f,0.2785f,0.8781f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.624 ~ #termitaille:transparent run tp @s ~ ~-0.5 ~
