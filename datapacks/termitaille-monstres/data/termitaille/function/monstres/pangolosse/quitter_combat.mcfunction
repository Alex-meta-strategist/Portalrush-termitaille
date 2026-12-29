# Pangolosse. Cache sa barre de vie et renvoie ses renforts.
bossbar set termitaille:monstres/pangolosse players
execute as @e[type=minecraft:item_display,tag=termitaille.monstres.renfort] at @s run function moteur:monstre/effacer
