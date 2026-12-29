# Il est en boule : il part droit sur sa proie. Ses écailles arrêtent presque tout.
tag @s add termitaille.roule
scoreboard players set @s termitaille.monstres.rebonds 0
scoreboard players set @s termitaille.monstres.temps 0
scoreboard players set @s termitaille.monstres.dernier 0
data merge entity @s {NoGravity:1b,Motion:[0.0d,0.0d,0.0d]}
execute store result score @s termitaille.monstres.cap run data get entity @s Rotation[0]
execute on passengers if entity @s[tag=moteur.racine] run scoreboard players set @s affinites.armure 150
execute on passengers if entity @s[tag=moteur.racine] run scoreboard players set @s moteur.recharge 2000000000
execute on passengers if entity @s[tag=moteur.racine] run function termitaille:monstres/pangolosse/anim/boule
playsound minecraft:entity.ravager.roar hostile @a[distance=..64] ~ ~ ~ 1.4 1.3
