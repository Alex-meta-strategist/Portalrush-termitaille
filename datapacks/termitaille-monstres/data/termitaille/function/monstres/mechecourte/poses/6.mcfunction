# Mèchecourte, animation « crochet », pose 6
scoreboard players set @s moteur.pose 7
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0398f,-1.10873f,-0.0888f],left_rotation:[0.0627f,0.5414f,-0.0406f,0.8375f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0214f,-1.01773f,0.4343f],left_rotation:[-0.1722f,0.4979f,0.1971f,0.8268f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.399f,-1.27963f,0.5697f],left_rotation:[-0.5085f,0.3663f,0.3907f,0.6742f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.9089f,-1.20073f,0.8409f],left_rotation:[-0.2473f,0.4778f,0.2418f,0.8075f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.4721f,-0.87533f,-0.4828f],left_rotation:[-0.1311f,0.3224f,0.7349f,0.582f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.0376f,-0.65783f,-0.4737f],left_rotation:[-0.2904f,0.1012f,0.7961f,0.5212f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
