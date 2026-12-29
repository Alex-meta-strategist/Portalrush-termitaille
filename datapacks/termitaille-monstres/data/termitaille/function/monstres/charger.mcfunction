# Au chargement : les barres de vie des chefs, et les compteurs des pouvoirs.
scoreboard objectives add termitaille.monstres.var dummy
scoreboard players set #2 termitaille.monstres.var 2
scoreboard players set #18 termitaille.monstres.var 18
scoreboard players set #360 termitaille.monstres.var 360
# la TNT lancée : temps de vol, puis de mèche, et vitesse en millièmes de bloc
scoreboard objectives add termitaille.monstres.vol dummy
scoreboard objectives add termitaille.monstres.vx dummy
scoreboard objectives add termitaille.monstres.vy dummy
scoreboard objectives add termitaille.monstres.vz dummy
# Pangolosse en boule : direction, rebonds faits, temps écoulé ; et l'instant où un joueur peut de nouveau être renversé
scoreboard objectives add termitaille.monstres.cap dummy
scoreboard objectives add termitaille.monstres.rebonds dummy
scoreboard objectives add termitaille.monstres.temps dummy
scoreboard objectives add termitaille.monstres.dernier dummy
scoreboard objectives add termitaille.monstres.touche dummy
bossbar add termitaille:monstres/pangolosse {text:"Pangolosse",color:"gold",bold:true}
bossbar set termitaille:monstres/pangolosse name ["",{text:"Pangolosse",color:"gold",bold:true},{text:" ",font:"affinites:icones",color:"white"}]
bossbar set termitaille:monstres/pangolosse color red
bossbar set termitaille:monstres/pangolosse style notched_10
bossbar set termitaille:monstres/pangolosse max 1000
bossbar set termitaille:monstres/pangolosse players
