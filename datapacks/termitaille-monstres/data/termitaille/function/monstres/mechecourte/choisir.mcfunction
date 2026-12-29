# Mèchecourte. Hors action : se place face à la proie, attaque si possible, sinon marche.
execute if score @s moteur.rentre matches 1 run return run function termitaille:monstres/mechecourte/marcher
scoreboard players set #g moteur.var 0
execute on vehicle at @s if entity @a[tag=moteur.proie,distance=..2.2] run scoreboard players set #g moteur.var 1
execute if score #autres moteur.var matches 1.. on vehicle at @s if entity @e[tag=moteur.proie,distance=..2.2] run scoreboard players set #g moteur.var 1
execute if score @s moteur.allure matches 1 on vehicle at @s if entity @a[tag=moteur.proie,distance=..2.75] run scoreboard players set #g moteur.var 1
execute if score @s moteur.allure matches 1 if score #autres moteur.var matches 1.. on vehicle at @s if entity @e[tag=moteur.proie,distance=..2.75] run scoreboard players set #g moteur.var 1
execute unless score @s moteur.allure = #g moteur.var run function moteur:deplacement/allure
execute if score @s moteur.recharge <= #t moteur.var run function termitaille:monstres/mechecourte/attaquer
execute if score @s moteur.action matches 1 run return 0
function termitaille:monstres/mechecourte/marcher
