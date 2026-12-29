# Mèchecourte, animation « walk », pose 10
scoreboard players set @s moteur.pose 88
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.029f,-1.46792f,0.0219f],left_rotation:[-0.0001f,-0.0085f,-0.0157f,0.9998f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.0295f,-1.03452f,-0.1026f],left_rotation:[0.0783f,0.0098f,-0.0009f,0.9969f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.0214f,-0.50622f,0.1404f],left_rotation:[0.0282f,0.0012f,-0.0015f,0.9996f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.5162f,-1.16582f,1.1532f],left_rotation:[-0.3262f,0.0425f,-0.0604f,0.9424f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.1491f,-1.67452f,0.1239f],left_rotation:[-0.4116f,-0.0213f,0.0263f,0.9108f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.1652f,-1.91632f,0.1689f],left_rotation:[0.4482f,0.0069f,0.0329f,0.8933f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
