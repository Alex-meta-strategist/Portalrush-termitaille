# Pangolosse. Action « langue_fouet », tick 12.
tag @s add moteur.frappeur
execute positioned ^ ^1 ^3.6 as @e[type=#moteur:cibles,distance=..1.5] run function moteur:frapper {degats:4.6,magie:50,element:"sculk",par:"@n[tag=moteur.frappeur]"}
execute positioned ^ ^1 ^5.8 as @e[type=#moteur:cibles,distance=..1.5] run function moteur:frapper {degats:4.6,magie:50,element:"sculk",par:"@n[tag=moteur.frappeur]"}
execute positioned ^ ^1 ^7.6 as @e[type=#moteur:cibles,distance=..1.4] run function moteur:frapper {degats:4.6,magie:50,element:"sculk",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:entity.frog.tongue hostile @a[distance=..48] ~ ~ ~ 2 0.5
function termitaille:monstres/pangolosse/pouvoir/manger
