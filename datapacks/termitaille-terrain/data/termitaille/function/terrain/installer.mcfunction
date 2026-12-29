# Monte les bâtiments. À relancer pour réparer l'île : /function termitaille:terrain/installer
# Pendant le montage, aucun habitant n'apparaît.
scoreboard players set #montage termitaille.var 1
setworldspawn 0 101 134 180 0
tellraw @a {text:"Termitaille : préparation...",color:"gold"}
function termitaille:terrain/termine
