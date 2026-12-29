# Mèchecourte, animation « lancer », pose 9
scoreboard players set @s moteur.pose 56
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0449f,-1.82274f,1.3097f],left_rotation:[-0.0277f,0.2115f,-0.0124f,0.9769f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.6524f,-1.67644f,-0.0293f],left_rotation:[0.033f,0.1207f,0.1138f,0.9856f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.1731f,-1.71574f,0.1047f],left_rotation:[-0.2839f,-0.0106f,-0.0025f,0.9588f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.1845f,-2.03554f,0.3049f],left_rotation:[0.2395f,0.0406f,-0.0206f,0.9698f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
