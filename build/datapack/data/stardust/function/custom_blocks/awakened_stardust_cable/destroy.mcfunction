
#> stardust:custom_blocks/awakened_stardust_cable/destroy
#
# @executed	at @s
#
# @within	stardust:custom_blocks/no_block_below
#			stardust:custom_blocks/_groups/minecraft_player_head
#

# Datapack Energy
function energy:v1/api/break_cable


# Replace the item with the custom one
function stardust:custom_blocks/_drop/find {host:"minecraft:player_head"}
execute as @e[type=item,tag=stardust.drop,distance=..16] run function stardust:custom_blocks/awakened_stardust_cable/replace_item

# Decrease count scores
scoreboard players remove #total_custom_blocks stardust.data 1
scoreboard players remove #total_vanilla_player_head stardust.data 1
scoreboard players remove #total_awakened_stardust_cable stardust.data 1

# Kill the custom block entity
kill @s

