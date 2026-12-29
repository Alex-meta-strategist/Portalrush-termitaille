# Pangolosse. Met à jour la barre en haut de l'écran.
scoreboard players operation #b moteur.var = @s moteur.vie
scoreboard players set #100 moteur.var 100
scoreboard players operation #b moteur.var /= #100 moteur.var
execute store result bossbar termitaille:monstres/pangolosse value run scoreboard players get #b moteur.var
bossbar set termitaille:monstres/pangolosse players @a[distance=..60]
