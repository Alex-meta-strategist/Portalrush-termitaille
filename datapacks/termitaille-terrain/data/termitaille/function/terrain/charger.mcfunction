# Au chargement : règles de l'île et, la première fois, montage des bâtiments.
scoreboard objectives add termitaille.var dummy
gamerule minecraft:respawn_radius 0
gamerule minecraft:fire_spread_radius_around_player 0
schedule function termitaille:terrain/verifier 3s replace
