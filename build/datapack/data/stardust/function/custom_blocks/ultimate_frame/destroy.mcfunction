
#> stardust:custom_blocks/ultimate_frame/destroy
#
# @executed	at @s
#
# @within	stardust:custom_blocks/no_block_below
#			stardust:custom_blocks/_groups/minecraft_crying_obsidian
#

# Replace the item with the custom one
function stardust:custom_blocks/_drop/find {host:"minecraft:crying_obsidian"}
execute as @e[type=item,tag=stardust.drop,distance=..16] run function stardust:custom_blocks/ultimate_frame/replace_item

# Decrease count scores
scoreboard players remove #total_custom_blocks stardust.data 1
scoreboard players remove #total_vanilla_crying_obsidian stardust.data 1
scoreboard players remove #total_ultimate_frame stardust.data 1

# Kill the custom block entity
kill @s

