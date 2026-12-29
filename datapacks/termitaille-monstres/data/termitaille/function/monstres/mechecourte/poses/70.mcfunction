# Mèchecourte, animation « spawn », pose 2
scoreboard players set @s moteur.pose 71
scoreboard players add @s moteur.suite 2
execute on vehicle at @s rotated ~ 0 run function termitaille:monstres/mechecourte/coup/spawn_2
