
#> stardust:custom_blocks/stardust_dungeon_portal/destroy
#
# @executed	at @s
#
# @within	stardust:custom_blocks/no_block_below
#			stardust:custom_blocks/_groups/minecraft_red_nether_bricks
#

# Datapack Energy
function energy:v1/api/break_machine


# Replace the item with the custom one
function stardust:custom_blocks/_drop/find {host:"minecraft:red_nether_bricks"}
execute as @e[type=item,tag=stardust.drop,distance=..16] run function stardust:custom_blocks/stardust_dungeon_portal/replace_item

# Decrease count scores
scoreboard players remove #total_custom_blocks stardust.data 1
scoreboard players remove #total_vanilla_red_nether_bricks stardust.data 1
scoreboard players remove #total_stardust_dungeon_portal stardust.data 1

# Kill the custom block entity
kill @s

# Decrease the number of entities with second tag
scoreboard players remove #second_entities stardust.data 1

