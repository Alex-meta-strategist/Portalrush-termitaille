# Attend que chaque coffre soit chargé, puis le remplace par un coffre neuf.
execute unless loaded 18 101 101 run return run schedule function termitaille:butin/remplir 20t replace
execute unless loaded -26 101 87 run return run schedule function termitaille:butin/remplir 20t replace
execute unless loaded -12 101 79 run return run schedule function termitaille:butin/remplir 20t replace
execute unless loaded -46 93 27 run return run schedule function termitaille:butin/remplir 20t replace
execute unless loaded -28 93 13 run return run schedule function termitaille:butin/remplir 20t replace
execute unless loaded 44 87 -3 run return run schedule function termitaille:butin/remplir 20t replace
execute unless loaded 28 87 10 run return run schedule function termitaille:butin/remplir 20t replace
execute unless loaded 28 87 -19 run return run schedule function termitaille:butin/remplir 20t replace
execute unless loaded -45 80 -34 run return run schedule function termitaille:butin/remplir 20t replace
execute unless loaded -40 80 -59 run return run schedule function termitaille:butin/remplir 20t replace
execute unless loaded -10 80 -37 run return run schedule function termitaille:butin/remplir 20t replace
execute unless loaded 46 73 -70 run return run schedule function termitaille:butin/remplir 20t replace
execute unless loaded 28 72 -89 run return run schedule function termitaille:butin/remplir 20t replace
execute unless loaded 37 73 -61 run return run schedule function termitaille:butin/remplir 20t replace
execute unless loaded -23 65 -149 run return run schedule function termitaille:butin/remplir 20t replace
execute unless loaded -3 65 -149 run return run schedule function termitaille:butin/remplir 20t replace
data merge block 18 101 101 {Items:[]}
setblock 18 101 101 minecraft:air
setblock 18 101 101 minecraft:chest[facing=south]{LootTable:"termitaille:coffres/camp"}
data merge block -26 101 87 {Items:[]}
setblock -26 101 87 minecraft:air
setblock -26 101 87 minecraft:chest[facing=east]{LootTable:"termitaille:coffres/camp"}
data merge block -12 101 79 {Items:[]}
setblock -12 101 79 minecraft:air
setblock -12 101 79 minecraft:chest[facing=south]{LootTable:"termitaille:coffres/camp"}
data merge block -46 93 27 {Items:[]}
setblock -46 93 27 minecraft:air
setblock -46 93 27 minecraft:chest[facing=west]{LootTable:"termitaille:coffres/poudriere"}
data merge block -28 93 13 {Items:[]}
setblock -28 93 13 minecraft:air
setblock -28 93 13 minecraft:chest[facing=south]{LootTable:"termitaille:coffres/poudriere"}
data merge block 44 87 -3 {Items:[]}
setblock 44 87 -3 minecraft:air
setblock 44 87 -3 minecraft:chest[facing=west]{LootTable:"termitaille:coffres/colonie"}
data merge block 28 87 10 {Items:[]}
setblock 28 87 10 minecraft:air
setblock 28 87 10 minecraft:chest[facing=west]{LootTable:"termitaille:coffres/colonie"}
data merge block 28 87 -19 {Items:[]}
setblock 28 87 -19 minecraft:air
setblock 28 87 -19 minecraft:chest[facing=west]{LootTable:"termitaille:coffres/colonie"}
data merge block -45 80 -34 {Items:[]}
setblock -45 80 -34 minecraft:air
setblock -45 80 -34 minecraft:chest[facing=west]{LootTable:"termitaille:coffres/colonie"}
data merge block -40 80 -59 {Items:[]}
setblock -40 80 -59 minecraft:air
setblock -40 80 -59 minecraft:chest[facing=east]{LootTable:"termitaille:coffres/colonie"}
data merge block -10 80 -37 {Items:[]}
setblock -10 80 -37 minecraft:air
setblock -10 80 -37 minecraft:chest[facing=west]{LootTable:"termitaille:coffres/colonie"}
data merge block 46 73 -70 {Items:[]}
setblock 46 73 -70 minecraft:air
setblock 46 73 -70 minecraft:chest[facing=north]{LootTable:"termitaille:coffres/magasins"}
data merge block 28 72 -89 {Items:[]}
setblock 28 72 -89 minecraft:air
setblock 28 72 -89 minecraft:chest[facing=north]{LootTable:"termitaille:coffres/magasins"}
data merge block 37 73 -61 {Items:[]}
setblock 37 73 -61 minecraft:air
setblock 37 73 -61 minecraft:chest[facing=west]{LootTable:"termitaille:coffres/magasins"}
data merge block -23 65 -149 {Items:[]}
setblock -23 65 -149 minecraft:air
setblock -23 65 -149 minecraft:chest[facing=east]{LootTable:"termitaille:coffres/pangolosse"}
data merge block -3 65 -149 {Items:[]}
setblock -3 65 -149 minecraft:air
setblock -3 65 -149 minecraft:chest[facing=east]{LootTable:"termitaille:coffres/pangolosse"}
forceload remove 18 101
forceload remove -26 87
forceload remove -12 79
forceload remove -46 27
forceload remove -28 13
forceload remove 44 -3
forceload remove 28 10
forceload remove 28 -19
forceload remove -45 -34
forceload remove -40 -59
forceload remove -10 -37
forceload remove 46 -70
forceload remove 28 -89
forceload remove 37 -61
forceload remove -23 -149
forceload remove -3 -149
# Ces deux tronçons doivent rester chargés : le moteur s'en sert pour ses calculs.
forceload add -1 -1 0 0
tellraw @a {text:"Les coffres sont de nouveau pleins.",color:"green"}
