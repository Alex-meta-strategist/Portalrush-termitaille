# Pangolosse, animation « idle », pose 7
scoreboard players set @s moteur.pose 70
scoreboard players add @s moteur.suite 16
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[0.0648f,-1.3098f,2.2764f],left_rotation:[-0.0141f,0.0266f,-0.0158f,0.9994f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[0.0329f,-1.7731f,2.5442f],left_rotation:[-0.012f,0.0143f,-0.0174f,0.9997f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[0.0429f,-1.7165f,2.8278f],left_rotation:[-0.012f,0.0143f,-0.0174f,0.9997f],scale:[0.01f,0.01f,0.01f],right_rotation:[0f,0f,0f,1f]}}
