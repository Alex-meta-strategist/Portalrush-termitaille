# Trois demi-blocs par tick au plus, sans jamais traverser le sol.
execute unless block ~ ~-.5 ~ #termitaille:transparent run return run tp @s ~ ~ ~
scoreboard players add #pas termitaille.monstres.var 1
execute if score #pas termitaille.monstres.var matches 4.. run return run tp @s ~ ~ ~
execute positioned ~ ~-.5 ~ run function termitaille:monstres/enclumouche/pouvoir/tomber_pas
