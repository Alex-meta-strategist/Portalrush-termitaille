# Pangolosse, animation « boule_entrer », pose 4
scoreboard players set @s moteur.pose 23
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-1.60437f,1.065f],left_rotation:[0.2499f,0f,0f,0.9683f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-2.40667f,1.7424f],left_rotation:[0.4867f,0f,0f,0.8735f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-2.95847f,1.4746f],left_rotation:[0.4867f,0f,0f,0.8735f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-3.19947f,1.7132f],left_rotation:[0.4867f,0f,0f,0.8735f],scale:[0.01f,0.01f,0.01f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.5625f,-2.51747f,0.5355f],left_rotation:[-0.4869f,0f,0f,0.8735f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.5625f,-2.51747f,0.5355f],left_rotation:[-0.4869f,0f,0f,0.8735f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,-1.71927f,-1.1142f],left_rotation:[-0.2619f,0f,0f,0.9651f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-1.48457f,-1.759f],left_rotation:[0.068f,0f,0f,0.9977f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-1.56787f,-2.4751f],left_rotation:[0.1749f,0f,0f,0.9846f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
