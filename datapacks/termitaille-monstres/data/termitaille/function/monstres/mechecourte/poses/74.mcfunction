# Mèchecourte, animation « spawn », pose 6
scoreboard players set @s moteur.pose 75
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.175f,-1.82805f,0.1193f],left_rotation:[-0.3992f,0f,0f,0.9169f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.175f,-2.08495f,0.1661f],left_rotation:[0.4386f,0f,0f,0.8987f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.175f,-1.83885f,0.1071f],left_rotation:[-0.3527f,0f,0f,0.9357f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.175f,-2.10265f,0.1216f],left_rotation:[0.4829f,0f,0f,0.8757f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
