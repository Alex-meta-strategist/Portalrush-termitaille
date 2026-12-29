# Trop de rebonds : le voilà sur le dos, ventre à l'air. C'est le moment de frapper.
tag @s remove termitaille.roule
tag @s add termitaille.etourdi
scoreboard players set @s termitaille.monstres.temps 0
data merge entity @s {NoGravity:0b,Motion:[0.0d,0.0d,0.0d]}
execute on passengers if entity @s[tag=moteur.racine] run scoreboard players set @s affinites.armure 0
execute on passengers if entity @s[tag=moteur.racine] run function termitaille:monstres/pangolosse/anim/etourdi
title @a[distance=..60] actionbar {text:"Pangolosse est sur le dos : frappe !",color:"gold",bold:true}
playsound minecraft:entity.sniffer.hurt hostile @a[distance=..64] ~ ~ ~ 2 0.5
