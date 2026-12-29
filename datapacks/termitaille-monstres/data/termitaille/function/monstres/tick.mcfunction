# À chaque tick : œufs qui viennent d'être posés, puis les pouvoirs en cours.
execute as @e[type=minecraft:wolf,tag=termitaille.monstres.oeuf] at @s run function termitaille:monstres/oeufs/eclore
# la TNT en vol ou posée
execute as @e[type=minecraft:block_display,tag=termitaille.tnt] at @s run function termitaille:monstres/tnt/tick
# Pangolosse en boule, puis sur le dos
execute as @e[type=minecraft:ravager,tag=termitaille.roule] at @s run function termitaille:monstres/pangolosse/pouvoir/rouler
execute as @e[type=minecraft:ravager,tag=termitaille.etourdi] at @s run function termitaille:monstres/pangolosse/pouvoir/etourdi
