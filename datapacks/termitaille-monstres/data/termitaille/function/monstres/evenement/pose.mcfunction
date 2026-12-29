# Le moteur demande « pose » : on répond avec la fonction du bon monstre.
execute if entity @s[tag=termitaille.monstres.racine.piochon] run return run function termitaille:monstres/piochon/jouer_pose with storage moteur:tmp
execute if entity @s[tag=termitaille.monstres.racine.mechecourte] run return run function termitaille:monstres/mechecourte/jouer_pose with storage moteur:tmp
execute if entity @s[tag=termitaille.monstres.racine.enclumouche] run return run function termitaille:monstres/enclumouche/jouer_pose with storage moteur:tmp
execute if entity @s[tag=termitaille.monstres.racine.pangolosse] run return run function termitaille:monstres/pangolosse/jouer_pose with storage moteur:tmp
