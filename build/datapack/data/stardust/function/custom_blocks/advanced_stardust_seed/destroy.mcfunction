
#> stardust:custom_blocks/advanced_stardust_seed/destroy
#
# @executed	at @s
#
# @within	stardust:custom_blocks/no_block_below
#			stardust:custom_blocks/_groups/minecraft_moss_carpet
#

# Replace the item with the custom one
scoreboard players operation #growth_time stardust.data = @s stardust.growth_time
function stardust:custom_blocks/_drop/find {host:"minecraft:moss_carpet"}
execute as @e[type=item,tag=stardust.drop,distance=..16] run function stardust:custom_blocks/advanced_stardust_seed/replace_item

# Decrease count scores
scoreboard players remove #total_custom_blocks stardust.data 1
scoreboard players remove #total_vanilla_moss_carpet stardust.data 1
scoreboard players remove #total_advanced_stardust_seed stardust.data 1

# Kill the custom block entity
kill @s

# Decrease the number of entities with minute tag
scoreboard players remove #minute_entities stardust.data 1

