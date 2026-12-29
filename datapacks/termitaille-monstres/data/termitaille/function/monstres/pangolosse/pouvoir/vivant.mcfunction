# #o vaut 1 s'il porte encore son modèle.
scoreboard players set #o termitaille.monstres.var 0
execute on passengers if entity @s[tag=moteur.racine] run scoreboard players set #o termitaille.monstres.var 1
execute if score #o termitaille.monstres.var matches 1 run return 1
tag @s remove termitaille.roule
tag @s remove termitaille.etourdi
return fail
