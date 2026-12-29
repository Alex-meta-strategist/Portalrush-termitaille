execute if entity @s[tag=termitaille.monstres.oeuf.piochon] run function termitaille:monstres/invoquer/piochon
execute if entity @s[tag=termitaille.monstres.oeuf.mechecourte] run function termitaille:monstres/invoquer/mechecourte
execute if entity @s[tag=termitaille.monstres.oeuf.enclumouche] run function termitaille:monstres/invoquer/enclumouche
execute if entity @s[tag=termitaille.monstres.oeuf.pangolosse] run function termitaille:monstres/invoquer/pangolosse
tag @s remove termitaille.monstres.oeuf
tp @s ~ -400 ~
kill @s
