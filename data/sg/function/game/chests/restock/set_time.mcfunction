execute store result score $RestockTimer chestRestock run data get storage sg:options Options.chest_restock_time
scoreboard players set $Restocking chestRestock 1

schedule function sg:game/chests/restock/timer 1s