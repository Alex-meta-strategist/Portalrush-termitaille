# Au chargement : prépare les compteurs et lance la boucle.
scoreboard objectives add termitaille.var dummy
scoreboard objectives add termitaille.etat dummy
scoreboard objectives add termitaille.absent dummy
execute unless score #peuplee termitaille.var matches 1 run function termitaille:habitants/tous_presents
schedule function termitaille:habitants/boucle 2s replace
