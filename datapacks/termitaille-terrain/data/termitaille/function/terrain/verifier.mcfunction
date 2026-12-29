# La première fois seulement : remplit les coffres, puis monte l'île.
execute unless score #installe termitaille.var matches 1 run function termitaille:butin/reinitialiser
execute unless score #installe termitaille.var matches 1 run function termitaille:terrain/installer
