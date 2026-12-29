# Annonce du chef (appelé par #gardes:reveil).
execute unless entity @s[tag=termitaille.habitant,tag=gardes.chef] run return 0
title @a[distance=..64] times 8 50 16
title @a[distance=..64] subtitle {text:"Il a vu les murs. Puis il t'a vu",color:"yellow"}
title @a[distance=..64] title {text:"Pangolosse",color:"gold",bold:true}
playsound minecraft:entity.ender_dragon.growl hostile @a[distance=..64] ~ ~ ~ 2 0.6
playsound minecraft:entity.lightning_bolt.thunder hostile @a[distance=..64] ~ ~ ~ 1.5 0.7
