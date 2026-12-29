# Pangolosse, animation « langue_fouet », pose 2
scoreboard players set @s moteur.pose 75
scoreboard players add @s moteur.suite 2
execute on vehicle at @s run function moteur:deplacement/viser
execute on vehicle at @s rotated ~ 0 run function termitaille:monstres/pangolosse/coup/langue_fouet_2
