# Enclumouche, animation « death », pose 10
scoreboard players set @s moteur.pose 56
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.101f,-1.07944f,0.9661f],left_rotation:[0.3157f,-0.0399f,-0.1372f,0.938f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.2147f,-0.35764f,1.094f],left_rotation:[0.0223f,-0.1459f,-0.0115f,0.989f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.2775f,-0.38254f,1.097f],left_rotation:[0.0279f,0.114f,-0.0856f,0.9894f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.2113f,-0.08054f,0.1961f],left_rotation:[0.0085f,0.0026f,-0.1281f,0.9917f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.8757f,0.00916f,-0.4684f],left_rotation:[-0.0069f,0.0001f,-0.2777f,0.9606f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[1.105f,0.08116f,0.1713f],left_rotation:[-0.0069f,-0.0012f,0.254f,0.9672f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.9012f,-0.04264f,-0.4684f],left_rotation:[-0.0069f,-0.0012f,0.254f,0.9672f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.223 ~ #termitaille:transparent run tp @s ~ ~-0.5 ~
