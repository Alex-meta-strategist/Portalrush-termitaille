# Pangolosse. Valeurs de départ des compteurs.
scoreboard players set @s moteur.action 0
scoreboard players set @s moteur.mort 0
scoreboard players set @s moteur.arret 0
scoreboard players set @s moteur.rouge 0
scoreboard players set @s moteur.allure 0
scoreboard players set @s moteur.loin 0
scoreboard players set @s moteur.dort 0
scoreboard players set @s moteur.rentre 0
scoreboard players set @s moteur.depart 0
scoreboard players set @s moteur.vie 100000
execute store result score @s moteur.phase run random value 0..3
execute store result score @s moteur.recharge run random value 10..30
scoreboard players operation @s moteur.recharge += #t moteur.var
execute store result score @s moteur.recharge2 run random value 60..160
scoreboard players operation @s moteur.recharge2 += #t moteur.var
execute store result score @s moteur.bruit run random value 40..160
scoreboard players operation @s moteur.bruit += #t moteur.var
tag @s add moteur.permanent
function affinites:monstre/neuf
scoreboard players set @s affinites.armure 32
scoreboard players set @s affinites.sculk 44
