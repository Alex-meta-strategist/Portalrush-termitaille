# Où est le mur ? #n : nombre de directions bouchées ; #s : somme de leurs angles, par rapport à la course.
scoreboard players set #n termitaille.monstres.var 0
scoreboard players set #s termitaille.monstres.var 0
execute rotated ~-75 0 positioned ^ ^ ^1.65 run function termitaille:monstres/pangolosse/pouvoir/sonde {a:-75}
execute rotated ~-50 0 positioned ^ ^ ^1.65 run function termitaille:monstres/pangolosse/pouvoir/sonde {a:-50}
execute rotated ~-25 0 positioned ^ ^ ^1.65 run function termitaille:monstres/pangolosse/pouvoir/sonde {a:-25}
execute rotated ~0 0 positioned ^ ^ ^1.65 run function termitaille:monstres/pangolosse/pouvoir/sonde {a:0}
execute rotated ~25 0 positioned ^ ^ ^1.65 run function termitaille:monstres/pangolosse/pouvoir/sonde {a:25}
execute rotated ~50 0 positioned ^ ^ ^1.65 run function termitaille:monstres/pangolosse/pouvoir/sonde {a:50}
execute rotated ~75 0 positioned ^ ^ ^1.65 run function termitaille:monstres/pangolosse/pouvoir/sonde {a:75}
