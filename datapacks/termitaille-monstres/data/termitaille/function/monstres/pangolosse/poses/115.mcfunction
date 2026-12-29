# Pangolosse, animation « walk », pose 13
scoreboard players set @s moteur.pose 104
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.566f,-2.40203f,0.8905f],left_rotation:[-0.5033f,-0.0409f,0.0322f,0.8625f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.049f,-1.48553f,-2.2675f],left_rotation:[0.0346f,-0.2094f,0.0961f,0.9725f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.5639f,-2.10273f,-1.341f],left_rotation:[-0.1311f,-0.0006f,-0.001f,0.9914f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.5631f,-2.44383f,-1.1823f],left_rotation:[0.1938f,-0.0008f,-0.0007f,0.981f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
