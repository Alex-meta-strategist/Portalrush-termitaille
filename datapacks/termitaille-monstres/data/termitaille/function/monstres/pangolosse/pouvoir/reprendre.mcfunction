tag @s remove termitaille.etourdi
execute on passengers if entity @s[tag=moteur.racine] run scoreboard players operation @s moteur.recharge = #t moteur.var
execute on passengers if entity @s[tag=moteur.racine] run scoreboard players add @s moteur.recharge 20
execute on passengers if entity @s[tag=moteur.racine] run function termitaille:monstres/pangolosse/fin_action
