# Arguments : cap (degrés), pas (blocs)
$execute rotated $(cap) 0 positioned ^ ^ ^$(pas) run function termitaille:monstres/pangolosse/pouvoir/sonder
execute if score #n termitaille.monstres.var matches 1.. run return run function termitaille:monstres/pangolosse/pouvoir/rebondir
$execute rotated $(cap) 0 run tp @s ^ ^ ^$(pas) ~ 0
execute at @s run function termitaille:monstres/pangolosse/pouvoir/tourner
