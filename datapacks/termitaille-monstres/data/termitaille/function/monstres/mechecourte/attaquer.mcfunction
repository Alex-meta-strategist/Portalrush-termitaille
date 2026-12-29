# Mèchecourte. Choisit une attaque selon la distance (#p1 proche, #p2 moyenne, #p3 loin) et le hasard (#h).
scoreboard players set #p1 moteur.var 0
scoreboard players set #p2 moteur.var 0
scoreboard players set #p3 moteur.var 0
execute on vehicle at @s if entity @a[tag=moteur.proie,distance=..18] run scoreboard players set #p3 moteur.var 1
execute if score #autres moteur.var matches 1.. on vehicle at @s if entity @e[tag=moteur.proie,distance=..18] run scoreboard players set #p3 moteur.var 1
execute if score #p3 moteur.var matches 0 run return 0
# en groupe, ils se relaient : au plus une attaque en cours, plus une par joueur proche
scoreboard players set #encours moteur.var -1
execute on vehicle at @s as @a[tag=moteur.proie,distance=..12] run scoreboard players remove #encours moteur.var 1
execute on vehicle at @s as @e[type=minecraft:item_display,tag=moteur.racine,scores={moteur.action=1,moteur.mort=0},distance=..10] run scoreboard players add #encours moteur.var 1
execute if score #encours moteur.var matches 0.. run return 0
execute on vehicle at @s if entity @a[tag=moteur.proie,distance=..5.5] run scoreboard players set #p2 moteur.var 1
execute if score #autres moteur.var matches 1.. on vehicle at @s if entity @e[tag=moteur.proie,distance=..5.5] run scoreboard players set #p2 moteur.var 1
execute on vehicle at @s if entity @a[tag=moteur.proie,distance=..2.8] run scoreboard players set #p1 moteur.var 1
execute if score #autres moteur.var matches 1.. on vehicle at @s if entity @e[tag=moteur.proie,distance=..2.8] run scoreboard players set #p1 moteur.var 1
execute store result score #h moteur.var run random value 1..100
execute if score #p1 moteur.var matches 1 run return run function termitaille:monstres/mechecourte/action/crochet
execute if score #p3 moteur.var matches 1 if score #h moteur.var matches ..60 run return run function termitaille:monstres/mechecourte/action/lancer
