# À chaque tick, en boule.
execute unless function termitaille:monstres/pangolosse/pouvoir/vivant run return 0
scoreboard players add @s termitaille.monstres.temps 1
execute if score @s termitaille.monstres.temps matches 300.. run return run function termitaille:monstres/pangolosse/pouvoir/basculer
# plus vite à chaque rebond : de 11 à 21 blocs par seconde
scoreboard players operation #p termitaille.monstres.var = @s termitaille.monstres.rebonds
scoreboard players set #k termitaille.monstres.var 8
scoreboard players operation #p termitaille.monstres.var *= #k termitaille.monstres.var
scoreboard players add #p termitaille.monstres.var 55
execute if score #p termitaille.monstres.var matches 105.. run scoreboard players set #p termitaille.monstres.var 105
execute store result storage termitaille:tmp r.pas double .01 run scoreboard players get #p termitaille.monstres.var
execute store result storage termitaille:tmp r.cap int 1 run scoreboard players get @s termitaille.monstres.cap
function termitaille:monstres/pangolosse/pouvoir/pas with storage termitaille:tmp r
execute at @s run function termitaille:monstres/pangolosse/pouvoir/passage
