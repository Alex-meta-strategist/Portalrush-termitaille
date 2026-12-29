# Pangolosse, animation « bite », pose 11
scoreboard players set @s moteur.pose 12
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-1.35458f,1.3125f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0178f,-1.36348f,2.3067f],left_rotation:[-0.0046f,0.0117f,0.0082f,0.9999f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0311f,-1.81928f,2.5673f],left_rotation:[-0.0018f,0.0117f,0.0083f,0.9999f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.5625f,-2.42818f,0.6561f],left_rotation:[-0.232f,0f,0f,0.9727f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-1.99308f,-2.9704f],left_rotation:[0.0179f,0f,0f,0.9998f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.5625f,-2.13458f,-0.8302f],left_rotation:[0.5324f,0f,0f,0.8465f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os21] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.5625f,-2.13458f,-0.8302f],left_rotation:[0.5324f,0f,0f,0.8465f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
