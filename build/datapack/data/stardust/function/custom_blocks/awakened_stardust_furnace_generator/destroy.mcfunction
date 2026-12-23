
#> stardust:custom_blocks/awakened_stardust_furnace_generator/destroy
#
# @executed	at @s
#
# @within	stardust:custom_blocks/no_block_below
#			stardust:custom_blocks/_groups/minecraft_furnace
#

# Datapack Energy
function energy:v1/api/break_machine


# Replace the item with the custom one
function stardust:custom_blocks/_drop/find {host:"minecraft:furnace"}
execute as @e[type=item,tag=stardust.drop,distance=..16] run function stardust:custom_blocks/awakened_stardust_furnace_generator/replace_item

# Decrease count scores
scoreboard players remove #total_custom_blocks stardust.data 1
scoreboard players remove #total_vanilla_furnace stardust.data 1
scoreboard players remove #total_awakened_stardust_furnace_generator stardust.data 1

# Kill the custom block entity
kill @s

# Decrease the number of entities with second tag
scoreboard players remove #second_entities stardust.data 1

