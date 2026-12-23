
#> stardust:custom_blocks/quintuple_compressed_cobblestone/destroy
#
# @executed	at @s
#
# @within	stardust:custom_blocks/no_block_below
#			stardust:custom_blocks/_groups/minecraft_obsidian
#

# Replace the item with the custom one
function stardust:custom_blocks/_drop/find {host:"minecraft:obsidian"}
execute as @e[type=item,tag=stardust.drop,distance=..16] run function stardust:custom_blocks/quintuple_compressed_cobblestone/replace_item

# Decrease count scores
scoreboard players remove #total_custom_blocks stardust.data 1
scoreboard players remove #total_vanilla_obsidian stardust.data 1
scoreboard players remove #total_quintuple_compressed_cobblestone stardust.data 1

# Kill the custom block entity
kill @s

