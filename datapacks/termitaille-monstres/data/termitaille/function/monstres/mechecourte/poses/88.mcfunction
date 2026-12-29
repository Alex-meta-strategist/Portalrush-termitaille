# Mèchecourte, animation « walk », pose 11
scoreboard players set @s moteur.pose 89
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.5094f,-0.94901f,0.1734f],left_rotation:[-0.2269f,0.0375f,-0.0637f,0.9711f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.4647f,-0.96361f,0.0659f],left_rotation:[0.0717f,0.0054f,0.069f,0.995f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.547f,-1.54221f,0.2354f],left_rotation:[-0.216f,-0.0147f,0.068f,0.9739f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.2009f,-1.70431f,0.0496f],left_rotation:[-0.1693f,-0.0123f,0.0208f,0.9853f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.172f,-2.06431f,0.1383f],left_rotation:[-0.0184f,0.0012f,-0.0007f,0.9998f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
