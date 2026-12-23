
#> stardust:custom_blocks/awakened_stardust_battery/destroy
#
# @executed	at @s
#
# @within	stardust:custom_blocks/no_block_below
#			stardust:custom_blocks/_groups/minecraft_crimson_hyphae
#

# Keep energy when destroying the block
scoreboard players operation #storage stardust.data = @s energy.storage

# Datapack Energy
function energy:v1/api/break_machine


# Replace the item with the custom one
function stardust:custom_blocks/_drop/find {host:"minecraft:crimson_hyphae"}
execute as @e[type=item,tag=stardust.drop,distance=..16] run function stardust:custom_blocks/awakened_stardust_battery/replace_item

# Decrease count scores
scoreboard players remove #total_custom_blocks stardust.data 1
scoreboard players remove #total_vanilla_crimson_hyphae stardust.data 1
scoreboard players remove #total_awakened_stardust_battery stardust.data 1

# Kill the custom block entity
kill @s

