
#> stardust:custom_blocks/awakened_stardust_solar_panel/destroy
#
# @executed	at @s
#
# @within	stardust:custom_blocks/no_block_below
#			stardust:custom_blocks/_groups/minecraft_daylight_detector
#

# Datapack Energy
function energy:v1/api/break_machine


# Replace the item with the custom one
function stardust:custom_blocks/_drop/find {host:"minecraft:daylight_detector"}
execute as @e[type=item,tag=stardust.drop,distance=..16] run function stardust:custom_blocks/awakened_stardust_solar_panel/replace_item

# Decrease count scores
scoreboard players remove #total_custom_blocks stardust.data 1
scoreboard players remove #total_vanilla_daylight_detector stardust.data 1
scoreboard players remove #total_awakened_stardust_solar_panel stardust.data 1

# Kill the custom block entity
kill @s

# Decrease the number of entities with second tag
scoreboard players remove #second_entities stardust.data 1

