# Un joueur a frappé : si l'arme a un pouvoir, il se déclenche (au plus une fois toutes les 9 ticks).
advancement revoke @s only termitaille:armes/coup_porte
execute if score @s termitaille.armes.pouvoir > #t termitaille.armes.var run return 0
scoreboard players operation @s termitaille.armes.pouvoir = #t termitaille.armes.var
scoreboard players add @s termitaille.armes.pouvoir 9
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"termitaille:pioche_piochon"}] run return run function termitaille:armes/pouvoir/pioche_piochon
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"termitaille:crochet_mecheur"}] run return run function termitaille:armes/pouvoir/crochet_mecheur
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"termitaille:enclume_volante"}] run return run function termitaille:armes/pouvoir/enclume_volante
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"termitaille:ecaille_pangolosse"}] run return run function termitaille:armes/pouvoir/ecaille_pangolosse
