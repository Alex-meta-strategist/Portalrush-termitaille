# Pangolosse. Appelée tous les 4 ticks par le moteur, tant que le monstre est éveillé.
scoreboard players set #o moteur.var 0
execute on vehicle run scoreboard players set #o moteur.var 1
execute if score #o moteur.var matches 0 run return run function termitaille:monstres/pangolosse/mourir
execute if score #q20 moteur.var matches 0..3 run function moteur:monstre/lire_vie
execute if score @s moteur.mort matches 1 run return 0
execute if score @s moteur.rouge matches 1 if score @s moteur.rouge_fin <= #t moteur.var run function moteur:monstre/palir
execute if score @s moteur.bruit <= #t moteur.var run function termitaille:monstres/pangolosse/bruit
function termitaille:monstres/pangolosse/barre_de_vie
execute if score @s moteur.action matches 0 run function termitaille:monstres/pangolosse/choisir
