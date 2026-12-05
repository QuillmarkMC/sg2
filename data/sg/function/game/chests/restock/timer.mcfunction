scoreboard players remove $RestockTimer chestRestock 1

#one minute warning for chest restock
execute if score $RestockTimer chestRestock matches 60 as @a at @s run playsound block.anvil.place ambient @s ~ ~ ~ 0.75
execute if score $RestockTimer chestRestock matches 60 if data storage sg:options {Options:{chest_restock_mode:"all"}} run tellraw @a [{"text":"[!] ","color":"yellow","bold": true},{"translate":"sg.game.chest.restock.soon.all","bold": false,"color": "white"}]
execute if score $RestockTimer chestRestock matches 60 if data storage sg:options {Options:{chest_restock_mode:"cornucopia"}} run tellraw @a [{"text":"[!] ","color":"yellow","bold": true},{"translate":"sg.game.chest.restock.soon.cornucopia","bold": false,"color": "white"}]

execute if score $RestockTimer chestRestock matches 1.. run schedule function sg:game/chests/restock/timer 1s
execute if score $RestockTimer chestRestock matches ..0 run function sg:game/chests/restock/start