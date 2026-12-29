# Pangolosse. Commence l'action « boule_entrer ».
scoreboard players set @s moteur.action 1
execute store result score @s moteur.recharge run random value 38..52
scoreboard players operation @s moteur.recharge += #t moteur.var
scoreboard players set @s moteur.recharge2 520
scoreboard players operation @s moteur.recharge2 += #t moteur.var
execute on vehicle at @s run function moteur:deplacement/figer
function termitaille:monstres/pangolosse/anim/boule_entrer
