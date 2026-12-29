# Enclumouche. Commence l'action « chute ».
scoreboard players set @s moteur.action 1
execute store result score @s moteur.recharge run random value 70..84
scoreboard players operation @s moteur.recharge += #t moteur.var
scoreboard players set @s moteur.recharge2 150
scoreboard players operation @s moteur.recharge2 += #t moteur.var
execute on vehicle at @s run function moteur:deplacement/figer
function termitaille:monstres/enclumouche/anim/chute
