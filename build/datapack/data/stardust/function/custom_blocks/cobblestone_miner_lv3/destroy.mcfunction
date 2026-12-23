
#> stardust:custom_blocks/cobblestone_miner_lv3/destroy
#
# @executed	at @s
#
# @within	stardust:custom_blocks/no_block_below
#			stardust:custom_blocks/_groups/minecraft_cobbled_deepslate
#

# Replace the item with the custom one
function stardust:custom_blocks/_drop/find {host:"minecraft:cobbled_deepslate"}
execute as @e[type=item,tag=stardust.drop,distance=..16] run function stardust:custom_blocks/cobblestone_miner_lv3/replace_item

# Decrease count scores
scoreboard players remove #total_custom_blocks stardust.data 1
scoreboard players remove #total_vanilla_cobbled_deepslate stardust.data 1
scoreboard players remove #total_cobblestone_miner_lv3 stardust.data 1

# Kill the custom block entity
kill @s

# Decrease the number of entities with minute tag
scoreboard players remove #minute_entities stardust.data 1

