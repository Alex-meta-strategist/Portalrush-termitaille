# Arguments : x, y, z (déplacement de ce tick)
$execute positioned ~$(x) ~$(y) ~$(z) unless block ~ ~ ~ #termitaille:transparent run return run function termitaille:monstres/tnt/poser
$tp @s ~$(x) ~$(y) ~$(z)
execute if score @s termitaille.monstres.vol matches 60.. run kill @s
