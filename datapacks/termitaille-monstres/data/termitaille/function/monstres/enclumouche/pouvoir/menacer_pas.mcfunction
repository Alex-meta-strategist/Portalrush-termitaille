# Son ombre, au sol.
scoreboard players add #pas termitaille.monstres.var 1
execute if score #pas termitaille.monstres.var matches 24.. run return 0
execute if block ~ ~-1 ~ #termitaille:transparent positioned ~ ~-1 ~ run return run function termitaille:monstres/enclumouche/pouvoir/menacer_pas
execute rotated ~0 0 run particle minecraft:dust{color:[0.1,0.1,0.15],scale:1.6} ^ ^0.15 ^2.3 .05 0 .05 0 1 force @a[distance=..64]
execute rotated ~25.7143 0 run particle minecraft:dust{color:[0.1,0.1,0.15],scale:1.6} ^ ^0.15 ^2.3 .05 0 .05 0 1 force @a[distance=..64]
execute rotated ~51.4286 0 run particle minecraft:dust{color:[0.1,0.1,0.15],scale:1.6} ^ ^0.15 ^2.3 .05 0 .05 0 1 force @a[distance=..64]
execute rotated ~77.1429 0 run particle minecraft:dust{color:[0.1,0.1,0.15],scale:1.6} ^ ^0.15 ^2.3 .05 0 .05 0 1 force @a[distance=..64]
execute rotated ~102.857 0 run particle minecraft:dust{color:[0.1,0.1,0.15],scale:1.6} ^ ^0.15 ^2.3 .05 0 .05 0 1 force @a[distance=..64]
execute rotated ~128.571 0 run particle minecraft:dust{color:[0.1,0.1,0.15],scale:1.6} ^ ^0.15 ^2.3 .05 0 .05 0 1 force @a[distance=..64]
execute rotated ~154.286 0 run particle minecraft:dust{color:[0.1,0.1,0.15],scale:1.6} ^ ^0.15 ^2.3 .05 0 .05 0 1 force @a[distance=..64]
execute rotated ~180 0 run particle minecraft:dust{color:[0.1,0.1,0.15],scale:1.6} ^ ^0.15 ^2.3 .05 0 .05 0 1 force @a[distance=..64]
execute rotated ~205.714 0 run particle minecraft:dust{color:[0.1,0.1,0.15],scale:1.6} ^ ^0.15 ^2.3 .05 0 .05 0 1 force @a[distance=..64]
execute rotated ~231.429 0 run particle minecraft:dust{color:[0.1,0.1,0.15],scale:1.6} ^ ^0.15 ^2.3 .05 0 .05 0 1 force @a[distance=..64]
execute rotated ~257.143 0 run particle minecraft:dust{color:[0.1,0.1,0.15],scale:1.6} ^ ^0.15 ^2.3 .05 0 .05 0 1 force @a[distance=..64]
execute rotated ~282.857 0 run particle minecraft:dust{color:[0.1,0.1,0.15],scale:1.6} ^ ^0.15 ^2.3 .05 0 .05 0 1 force @a[distance=..64]
execute rotated ~308.571 0 run particle minecraft:dust{color:[0.1,0.1,0.15],scale:1.6} ^ ^0.15 ^2.3 .05 0 .05 0 1 force @a[distance=..64]
execute rotated ~334.286 0 run particle minecraft:dust{color:[0.1,0.1,0.15],scale:1.6} ^ ^0.15 ^2.3 .05 0 .05 0 1 force @a[distance=..64]
particle minecraft:dust{color:[0.15,0.15,0.2],scale:2.5} ~ ~.1 ~ .7 0 .7 0 14 force @a[distance=..64]
