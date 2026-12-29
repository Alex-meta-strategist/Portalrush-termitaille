tellraw @s ["",{text:"Termitaille  ",color:"gold"},{text:"[Aller au départ]",color:"green",click_event:{action:"run_command",command:"/function termitaille:depart"}}," ",{text:"[Tout remettre à neuf]",color:"light_purple",click_event:{action:"run_command",command:"/function termitaille:reinitialiser"}}]
function #termitaille:menu
