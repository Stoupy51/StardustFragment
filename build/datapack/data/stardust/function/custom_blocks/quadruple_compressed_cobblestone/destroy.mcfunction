
#> stardust:custom_blocks/quadruple_compressed_cobblestone/destroy
#
# @executed	at @s
#
# @within	stardust:custom_blocks/no_block_below
#			stardust:custom_blocks/_groups/minecraft_cobbled_deepslate
#

# Replace the item with the custom one
function stardust:custom_blocks/_drop/find {host:"minecraft:cobbled_deepslate"}
execute as @e[type=item,tag=stardust.drop,distance=..16] run function stardust:custom_blocks/quadruple_compressed_cobblestone/replace_item

# Decrease count scores
scoreboard players remove #total_custom_blocks stardust.data 1
scoreboard players remove #total_vanilla_cobbled_deepslate stardust.data 1
scoreboard players remove #total_quadruple_compressed_cobblestone stardust.data 1

# Kill the custom block entity
kill @s

