# Enclumouche. Choisit entre repos, marche et course selon la vitesse réelle.
scoreboard players set #a moteur.var 0
execute on vehicle if predicate moteur:bouge run scoreboard players set #a moteur.var 1
execute on vehicle if predicate moteur:court_ravager run scoreboard players set #a moteur.var 2
execute if score #a moteur.var = @s moteur.anim run return run scoreboard players set @s moteur.arret 0
execute if score @s moteur.anim matches 1..2 if score @s moteur.depart > #t moteur.var run return 0
execute if score #a moteur.var matches 0 if score @s moteur.anim matches 1..2 if score @s moteur.arret matches 0 run return run scoreboard players set @s moteur.arret 1
scoreboard players set @s moteur.arret 0
scoreboard players set @s moteur.depart 10
scoreboard players operation @s moteur.depart += #t moteur.var
execute if score #a moteur.var matches 2 run return run function termitaille:monstres/enclumouche/anim/run
execute if score #a moteur.var matches 1 run return run function termitaille:monstres/enclumouche/anim/walk
execute if score #a moteur.var matches 0 run return run function termitaille:monstres/enclumouche/anim/idle
