# Le moteur demande « attente » : on répond avec la fonction du bon monstre.
execute if entity @s[tag=termitaille.monstres.racine.piochon] run return run function termitaille:monstres/piochon/anim/idle
execute if entity @s[tag=termitaille.monstres.racine.mechecourte] run return run function termitaille:monstres/mechecourte/anim/idle
execute if entity @s[tag=termitaille.monstres.racine.enclumouche] run return run function termitaille:monstres/enclumouche/anim/idle
execute if entity @s[tag=termitaille.monstres.racine.pangolosse] run return run function termitaille:monstres/pangolosse/anim/idle
