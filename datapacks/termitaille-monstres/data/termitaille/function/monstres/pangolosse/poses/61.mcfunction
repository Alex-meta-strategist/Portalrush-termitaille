# Pangolosse, animation « etourdi », pose 12
scoreboard players set @s moteur.pose 62
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.5625f,-0.82088f,0.2661f],left_rotation:[0f,-0.0037f,-1f,0f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-1.09928f,-2.9729f],left_rotation:[0f,0.2978f,-0.9546f,0f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os21] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.5625f,-1.07418f,-1.0498f],left_rotation:[0f,-0.6794f,-0.7338f,0f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.5625f,-0.83548f,-1.3119f],left_rotation:[0f,-0.011f,-0.9999f,0f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
