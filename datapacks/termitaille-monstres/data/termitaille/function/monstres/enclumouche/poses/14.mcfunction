# Enclumouche, animation « chute », pose 3
scoreboard players set @s moteur.pose 15
scoreboard players add @s moteur.suite 2
execute on vehicle at @s run function moteur:deplacement/viser
