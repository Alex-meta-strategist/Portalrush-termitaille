# Enclumouche, animation « run », pose 10
scoreboard players set @s moteur.pose 91
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.1149f,-0.54439f,1.1413f],left_rotation:[0.0502f,-0.0567f,-0.0362f,0.9965f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.1969f,0.88021f,0.638f],left_rotation:[0.1551f,0.0766f,-0.4675f,0.8669f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.0467f,0.30641f,-0.2483f],left_rotation:[0.1732f,-0.0041f,-0.0138f,0.9848f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.1897f,0.79091f,0.638f],left_rotation:[0.1534f,-0.0827f,0.4359f,0.883f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.0066f,0.22971f,-0.2483f],left_rotation:[0.174f,-0.0024f,-0.0236f,0.9845f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
