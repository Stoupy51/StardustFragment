
#> stardust:custom_blocks/growth_accelerator/second_5
#
# @executed	as @e[tag=stardust.second_5] & at @s
#
# @within	stardust:custom_blocks/second_5
#

# Consume 5 times kW energy
execute unless score @s energy.storage matches 500.. run return 0
scoreboard players remove @s energy.storage 500

# Timer to 1 minute, stop function if not yet reached
scoreboard players add @s stardust.data 5
execute if score @s stardust.data matches ..59 run return run title @a[distance=..5] actionbar [{"score":{"objective":"stardust.data","name":"@s"},"color":"aqua"},{"text":"/","color":"yellow"},"60",{"translate":"stardust.s_before_activation","fallback":"s before activation","color":"yellow"}]
scoreboard players reset @s stardust.data

# Audio-visual effects when reaching 1 minute
playsound minecraft:block.beacon.activate block @a[distance=..50]
particle minecraft:happy_villager ~ ~ ~ 5 5 5 1 125 normal @a[distance=..50]

# Accelerate growth in a 21x21x21 area, one Y layer per second from top to bottom
scoreboard players set @s stardust.growth_layer 10
schedule function stardust:custom_blocks/growth_accelerator/grow_layers 1s replace

# Launch a signal for data packs that want their custom seed to be compatible.
function #stardust:calls/growth_accelerator

