# Piochon, animation « walk », pose 7
scoreboard players set @s moteur.pose 77
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.3338f,-1.42603f,0.0002f],left_rotation:[-0.0279f,-0.0042f,-0.0671f,0.9973f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.349f,-1.52873f,0.1354f],left_rotation:[-0.1692f,-0.0141f,-0.0712f,0.9829f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.2966f,-1.39063f,0.1865f],left_rotation:[-0.3812f,-0.0614f,0.0497f,0.9211f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.1424f,-1.63103f,0.0414f],left_rotation:[0.191f,-0.0013f,0.0303f,0.9811f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.1375f,-1.73453f,0.0727f],left_rotation:[0.0092f,0.0002f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
