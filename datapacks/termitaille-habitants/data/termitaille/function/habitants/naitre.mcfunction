# Installe un monstre endormi à son poste.  Arguments : n (numéro du poste), monstre (son dossier)
$scoreboard players set #p$(n) termitaille.etat 1
$scoreboard players set #p$(n) termitaille.absent 0
$scoreboard players set #poste moteur.var $(n)
scoreboard players remove #budget termitaille.var 1
$function gardes:placer {monstre:"$(monstre)"}
tag @e[type=minecraft:item_display,tag=moteur.racine,tag=gardes.nouveau] add termitaille.habitant
tag @e[type=minecraft:item_display,tag=moteur.racine,tag=gardes.nouveau] add termitaille.v2
tag @e[type=minecraft:item_display,tag=moteur.racine,tag=gardes.nouveau,tag=termitaille.monstres.racine.pangolosse] add gardes.chef
tag @e[type=minecraft:item_display,tag=moteur.racine,tag=gardes.nouveau] remove gardes.nouveau
