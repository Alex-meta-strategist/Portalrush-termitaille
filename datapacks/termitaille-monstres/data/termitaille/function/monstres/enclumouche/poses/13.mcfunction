# Enclumouche, animation « chute », pose 2
scoreboard players set @s moteur.pose 14
scoreboard players add @s moteur.suite 1
execute on vehicle at @s rotated ~ 0 run function termitaille:monstres/enclumouche/coup/chute_1
