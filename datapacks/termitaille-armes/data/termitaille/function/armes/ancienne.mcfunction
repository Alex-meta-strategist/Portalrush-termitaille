# Une arme ramassée avant l'arrivée des affinités : elle reçoit ses points, et sa chance de bonus (appelé par #affinites:ancienne_arme).
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"termitaille:pioche_piochon"}] run return run function affinites:bonus/ancienne {arme:"termitaille:armes/pioche_piochon",niveau:1}
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"termitaille:crochet_mecheur"}] run return run function affinites:bonus/ancienne {arme:"termitaille:armes/crochet_mecheur",niveau:1}
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"termitaille:enclume_volante"}] run return run function affinites:bonus/ancienne {arme:"termitaille:armes/enclume_volante",niveau:1}
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"termitaille:ecaille_pangolosse"}] run return run function affinites:bonus/ancienne {arme:"termitaille:armes/ecaille_pangolosse",niveau:1}
