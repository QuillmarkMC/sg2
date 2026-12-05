execute at @s run playsound entity.experience_orb.pickup ambient @s ~ ~ ~ 1 1
execute if score @s value matches ..0 run scoreboard players set @s value 1
execute if score @s value matches 360001.. run scoreboard players set @s value 360000
tellraw @s [{"text":"[!] ","color":"blue","bold": true},{"translate": "sg.lobby.options.actions.trigger.chest_restock_time","color": "white","bold": false,with:[{score:{name:"@s",objective:"value"}}]}]

execute store result storage sg:options Options.chest_restock_time int 1 run scoreboard players get @s value
