# Mèchecourte, animation « lancer », pose 10
scoreboard players set @s moteur.pose 57
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.1425f,-1.67443f,1.3166f],left_rotation:[-0.1021f,0.1653f,-0.0069f,0.9809f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
