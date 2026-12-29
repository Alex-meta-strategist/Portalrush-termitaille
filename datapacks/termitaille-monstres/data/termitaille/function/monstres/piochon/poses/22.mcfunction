# Piochon, animation « death », pose 10
scoreboard players set @s moteur.pose 23
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.0007f,-1.25597f,0.0251f],left_rotation:[0.1702f,-0.0016f,-0.0114f,0.9853f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0174f,-0.95807f,0.4655f],left_rotation:[0.4108f,0.0017f,0.0187f,0.9115f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.3014f,-1.07807f,0.1817f],left_rotation:[-0.0629f,0.0755f,-0.1562f,0.9828f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.0018f,-1.14007f,-0.3664f],left_rotation:[0.1313f,0.0009f,-0.0111f,0.9913f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.064 ~ #termitaille:transparent run tp @s ~ ~-0.5 ~
