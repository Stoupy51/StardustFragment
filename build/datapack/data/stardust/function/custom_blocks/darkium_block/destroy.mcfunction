
#> stardust:custom_blocks/darkium_block/destroy
#
# @executed	at @s
#
# @within	stardust:custom_blocks/no_block_below
#			stardust:custom_blocks/_groups/minecraft_netherite_block
#

# Replace the item with the custom one
function stardust:custom_blocks/_drop/find {host:"minecraft:netherite_block"}
execute as @e[type=item,tag=stardust.drop,distance=..16] run function stardust:custom_blocks/darkium_block/replace_item

# Decrease count scores
scoreboard players remove #total_custom_blocks stardust.data 1
scoreboard players remove #total_vanilla_netherite_block stardust.data 1
scoreboard players remove #total_darkium_block stardust.data 1

# Kill the custom block entity
kill @s

