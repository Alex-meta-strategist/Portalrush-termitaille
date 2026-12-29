# Il adore ça. L'angle du mur est la moyenne des directions bouchées ; il repart comme une bille.
# deux murs touchés coup sur coup, dans un coin, ne comptent que pour un
execute unless score @s termitaille.monstres.dernier > @s termitaille.monstres.temps run scoreboard players add @s termitaille.monstres.rebonds 1
scoreboard players operation @s termitaille.monstres.dernier = @s termitaille.monstres.temps
scoreboard players add @s termitaille.monstres.dernier 9
scoreboard players operation #s termitaille.monstres.var /= #n termitaille.monstres.var
scoreboard players operation #s termitaille.monstres.var *= #2 termitaille.monstres.var
scoreboard players operation @s termitaille.monstres.cap += #s termitaille.monstres.var
scoreboard players add @s termitaille.monstres.cap 180
scoreboard players operation @s termitaille.monstres.cap %= #360 termitaille.monstres.var
playsound minecraft:block.anvil.land hostile @a[distance=..64] ~ ~ ~ 1.2 0.5
playsound minecraft:entity.armadillo.land hostile @a[distance=..64] ~ ~ ~ 2 0.6
particle minecraft:block{block_state:"minecraft:smooth_sandstone"} ~ ~1.2 ~ 1.2 .9 1.2 0.2 50 normal @a[distance=..64]
particle minecraft:crit ~ ~1.3 ~ 1 .8 1 0.4 20 normal @a[distance=..64]
# cinq rebonds, ou sept quand il est en colère, et la tête lui tourne
scoreboard players set #max termitaille.monstres.var 5
execute on passengers if entity @s[tag=moteur.racine] run execute if score @s moteur.vie matches ..50000 run scoreboard players set #max termitaille.monstres.var 7
execute if score @s termitaille.monstres.rebonds >= #max termitaille.monstres.var run return run function termitaille:monstres/pangolosse/pouvoir/basculer
# un rebond sur deux, il vise
scoreboard players operation #r termitaille.monstres.var = @s termitaille.monstres.rebonds
scoreboard players operation #r termitaille.monstres.var %= #2 termitaille.monstres.var
execute if score #r termitaille.monstres.var matches 0 facing entity @p[tag=moteur.proie,distance=..50] feet rotated ~ 0 run function termitaille:monstres/pangolosse/pouvoir/viser
