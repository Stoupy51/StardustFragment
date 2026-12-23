
#> stardust:custom_blocks/growth_accelerator/destroy
#
# @executed	at @s
#
# @within	stardust:custom_blocks/no_block_below
#			stardust:custom_blocks/_groups/minecraft_diamond_block
#

# Datapack Energy
function energy:v1/api/break_machine


# Replace the item with the custom one
function stardust:custom_blocks/_drop/find {host:"minecraft:diamond_block"}
execute as @e[type=item,tag=stardust.drop,distance=..16] run function stardust:custom_blocks/growth_accelerator/replace_item

# Decrease count scores
scoreboard players remove #total_custom_blocks stardust.data 1
scoreboard players remove #total_vanilla_diamond_block stardust.data 1
scoreboard players remove #total_growth_accelerator stardust.data 1

# Kill the custom block entity
kill @s

# Decrease the number of entities with second_5 tag
scoreboard players remove #second_5_entities stardust.data 1

