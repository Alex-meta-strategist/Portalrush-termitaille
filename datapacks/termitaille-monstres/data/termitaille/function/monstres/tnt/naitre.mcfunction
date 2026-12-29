# Une TNT part d'ici vers les pieds de la proie la plus proche. Elle n'abîme aucun bloc.
summon minecraft:block_display ~ ~ ~ {Tags:["termitaille.tnt","termitaille.neuve"],teleport_duration:1,view_range:2f,brightness:{sky:15,block:13},block_state:{Name:"minecraft:tnt"},transformation:{translation:[-0.35f,0f,-0.35f],left_rotation:[0f,0f,0f,1f],scale:[0.7f,0.7f,0.7f],right_rotation:[0f,0f,0f,1f]}}
execute as @p[tag=moteur.proie,distance=..34] store result score #x termitaille.monstres.var run data get entity @s Pos[0] 1000
execute as @p[tag=moteur.proie,distance=..34] store result score #y termitaille.monstres.var run data get entity @s Pos[1] 1000
execute as @p[tag=moteur.proie,distance=..34] store result score #z termitaille.monstres.var run data get entity @s Pos[2] 1000
execute as @e[type=minecraft:block_display,tag=termitaille.neuve,distance=..1] run function termitaille:monstres/tnt/viser
