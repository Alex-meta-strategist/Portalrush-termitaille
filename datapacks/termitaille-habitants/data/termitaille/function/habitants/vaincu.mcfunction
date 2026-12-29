# Un habitant meurt : son poste reste vide. En mode paisible, il reviendra (appelé par #gardes:vaincu).
execute unless entity @s[tag=termitaille.habitant] run return 0
execute store result storage termitaille:tmp n int 1 run scoreboard players get @s gardes.poste
execute store result score #difficulte termitaille.var run difficulty
data modify storage termitaille:tmp etat set value 2
execute if score #difficulte termitaille.var matches 0 run data modify storage termitaille:tmp etat set value 0
function termitaille:habitants/noter with storage termitaille:tmp
execute if entity @s[tag=gardes.chef] unless score #difficulte termitaille.var matches 0 run function termitaille:habitants/chef/victoire
