# Piochon. Grognement au repos, puis tirage du prochain.
execute store result score @s moteur.bruit run random value 120..280
scoreboard players operation @s moteur.bruit += #t moteur.var
playsound minecraft:entity.silverfish.ambient hostile @a[distance=..48] ~ ~ ~ 0.7 0.7
