# Un habitant de Termitaille tombe (appelée par #moteur:mort). Avec Pangolosse, la TNT s'éteint.
execute unless entity @s[tag=termitaille.monstres.racine.pangolosse] run return 0
execute on vehicle run data modify entity @s NoGravity set value 0b
kill @e[type=minecraft:block_display,tag=termitaille.tnt,distance=..80]
