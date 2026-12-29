# Mèchecourte, animation « walk », pose 5
scoreboard players set @s moteur.pose 83
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.4924f,-1.02577f,0.0467f],left_rotation:[0.0206f,-0.0368f,-0.0706f,0.9966f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.6574f,-1.70387f,0.8052f],left_rotation:[-0.0639f,-0.0302f,-0.0744f,0.9947f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.4915f,-1.44097f,0.6417f],left_rotation:[-0.4733f,-0.0841f,0.0366f,0.8761f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
