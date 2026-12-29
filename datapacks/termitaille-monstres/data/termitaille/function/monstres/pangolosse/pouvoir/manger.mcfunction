# Un Piochon à portée de langue : il le gobe et reprend un peu de vie.
execute rotated ~ 0 positioned ^ ^ ^4.5 unless entity @e[type=minecraft:husk,tag=termitaille.monstres.piochon,distance=..4] run return 0
execute rotated ~ 0 positioned ^ ^ ^4.5 as @n[type=minecraft:husk,tag=termitaille.monstres.piochon,distance=..4] at @s run function termitaille:monstres/pangolosse/pouvoir/aplatir
playsound minecraft:entity.generic.eat hostile @a[distance=..48] ~ ~ ~ 2 0.5
particle minecraft:heart ~ ~2.4 ~ .8 .4 .8 0 6 normal @a[distance=..64]
execute on passengers if entity @s[tag=moteur.racine] run scoreboard players add @s moteur.vie 3000
execute on passengers if entity @s[tag=moteur.racine] run execute if score @s moteur.vie matches 100001.. run scoreboard players set @s moteur.vie 100000
scoreboard players set #v termitaille.monstres.var 0
execute on passengers if entity @s[tag=moteur.racine] run scoreboard players operation #v termitaille.monstres.var = @s moteur.vie
execute store result entity @s Health float .01 run scoreboard players get #v termitaille.monstres.var
