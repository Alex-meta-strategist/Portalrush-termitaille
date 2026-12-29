# Piochon, animation « idle », pose 4
scoreboard players set @s moteur.pose 37
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[0.0309f,-0.76233f,0.1683f],left_rotation:[0.0001f,0.0526f,0.0022f,0.9986f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[-0.249f,-0.32163f,0.2129f],left_rotation:[-0.1822f,0.0121f,0.2351f,0.9547f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
