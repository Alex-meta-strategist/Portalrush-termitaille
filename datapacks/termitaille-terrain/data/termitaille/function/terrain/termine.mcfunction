# Ce tronçon doit rester chargé : le moteur s'en sert pour ses calculs.
forceload add -1 -1 0 0
execute unless score #installe termitaille.var matches 1 run execute as @a run function termitaille:depart
scoreboard players set #installe termitaille.var 1
scoreboard players set #montage termitaille.var 0
tellraw @a {text:"Termitaille est prête.",color:"green"}
