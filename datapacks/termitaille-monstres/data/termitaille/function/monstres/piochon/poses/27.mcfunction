# Piochon, animation « death », pose 15
scoreboard players set @s moteur.pose 28
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0946f,-1.36882f,0.7585f],left_rotation:[0.6079f,-0.2746f,-0.2835f,0.689f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.1846f,-1.07882f,1.129f],left_rotation:[0.1625f,-0.3165f,-0.2833f,0.8906f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.1644f,-1.45302f,1.1645f],left_rotation:[0.3481f,0.0396f,-0.4305f,0.8318f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.1728f,-1.31292f,-0.1178f],left_rotation:[-0.9125f,0.0287f,0.1004f,-0.3954f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.0383f,-0.89362f,0.087f],left_rotation:[0.7123f,-0.0333f,-0.0322f,0.7003f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.064 ~ #termitaille:transparent run tp @s ~ ~-0.5 ~
