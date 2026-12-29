# Mèchecourte, animation « death », pose 17
scoreboard players set @s moteur.pose 32
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0.0252f,-1.68178f,0.6766f],left_rotation:[0.6796f,-0.0596f,-0.0498f,0.7294f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.624 ~ #termitaille:transparent run tp @s ~ ~-0.5 ~
