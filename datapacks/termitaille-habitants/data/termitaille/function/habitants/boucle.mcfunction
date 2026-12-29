# Deux fois par seconde. Trois apparitions au plus par passage, pour ne jamais ralentir le jeu.
schedule function termitaille:habitants/boucle 10t replace
execute if score #montage termitaille.var matches 1 run return 0
scoreboard players add #tour termitaille.var 1
execute if score #tour termitaille.var matches 10.. run scoreboard players set #tour termitaille.var 0
scoreboard players set #budget termitaille.var 3
execute store result score #difficulte termitaille.var run difficulty
execute unless score #difficulte termitaille.var matches 0 run function termitaille:habitants/apparitions
execute if score #tour termitaille.var matches 0 run function termitaille:habitants/absents/compter
execute if score #tour termitaille.var matches 1 run function termitaille:habitants/absents/constater
function termitaille:habitants/chef/surveiller
