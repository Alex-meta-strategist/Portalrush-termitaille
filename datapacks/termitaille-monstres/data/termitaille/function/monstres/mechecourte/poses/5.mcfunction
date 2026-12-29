# Mèchecourte, animation « crochet », pose 5
scoreboard players set @s moteur.pose 6
scoreboard players add @s moteur.suite 2
execute on vehicle at @s run function moteur:deplacement/viser
