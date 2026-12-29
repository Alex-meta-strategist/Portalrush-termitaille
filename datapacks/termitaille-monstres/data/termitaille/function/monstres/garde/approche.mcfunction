# Un garde demande si une proie est assez proche pour le réveiller ou le retenir. Une ligne par monstre.
execute if entity @s[tag=termitaille.monstres.racine.piochon] if entity @a[tag=moteur.proie,distance=..14] run scoreboard players set #proche moteur.var 1
execute if entity @s[tag=termitaille.monstres.racine.mechecourte] if entity @a[tag=moteur.proie,distance=..20] run scoreboard players set #proche moteur.var 1
execute if entity @s[tag=termitaille.monstres.racine.enclumouche] if entity @a[tag=moteur.proie,distance=..18] run scoreboard players set #proche moteur.var 1
execute if entity @s[tag=termitaille.monstres.racine.pangolosse] if entity @a[tag=moteur.proie,distance=..25] run scoreboard players set #proche moteur.var 1
