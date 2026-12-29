# Enclumouche, animation « chute », pose 15
scoreboard players set @s moteur.pose 27
scoreboard players add @s moteur.suite 1
execute on vehicle at @s rotated ~ 0 run function termitaille:monstres/enclumouche/coup/chute_15
