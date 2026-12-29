# Un habitant trop loin des joueurs est retiré : il réapparaîtra à son poste (appelé par #gardes:libere).
execute unless entity @s[tag=termitaille.habitant] run return 0
execute store result storage termitaille:tmp n int 1 run scoreboard players get @s gardes.poste
data modify storage termitaille:tmp etat set value 0
function termitaille:habitants/noter with storage termitaille:tmp
