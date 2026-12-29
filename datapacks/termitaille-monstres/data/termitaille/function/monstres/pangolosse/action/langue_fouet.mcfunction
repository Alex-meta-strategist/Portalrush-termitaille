# Pangolosse. Commence l'action « langue_fouet ».
scoreboard players set @s moteur.action 1
execute store result score @s moteur.recharge run random value 46..60
scoreboard players operation @s moteur.recharge += #t moteur.var
execute on vehicle at @s run function moteur:deplacement/figer
function termitaille:monstres/pangolosse/anim/langue_fouet
