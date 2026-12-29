scoreboard players operation @s termitaille.monstres.touche = #t moteur.var
scoreboard players add @s termitaille.monstres.touche 20
function moteur:frapper {degats:5.6,magie:50,element:"sculk",par:"@n[tag=moteur.frappeur]"}
effect give @s minecraft:levitation 1 3 true
execute at @s run playsound minecraft:entity.player.attack.knockback hostile @a[distance=..48] ~ ~ ~ 1.4 0.6
