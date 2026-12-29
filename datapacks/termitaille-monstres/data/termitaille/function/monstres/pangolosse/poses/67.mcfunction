# Pangolosse, animation « idle », pose 5
scoreboard players set @s moteur.pose 68
scoreboard players add @s moteur.suite 14
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[0.1435f,-1.42552f,2.2637f],left_rotation:[0.0131f,0.0773f,0.0055f,0.9969f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[0.1872f,-1.88802f,2.5047f],left_rotation:[0.0131f,0.0773f,0.0055f,0.9969f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[0.2308f,-1.84532f,2.7878f],left_rotation:[0.0131f,0.0773f,0.0055f,0.9969f],scale:[0.01f,0.01f,0.01f],right_rotation:[0f,0f,0f,1f]}}
