
#> stardust:custom_blocks/legendarium_seed/replace_item
#
# @executed	as @e[type=item,tag=stardust.drop,distance=..16]
#
# @within	stardust:custom_blocks/legendarium_seed/destroy [ as @e[type=item,tag=stardust.drop,distance=..16] ]
#

# The item destroy found or summoned for this block
tag @s remove stardust.drop

# Replace the item with the custom one
data modify entity @s Item.id set from storage stardust:items all.legendarium_seed.id
data modify entity @s Item.components set from storage stardust:items all.legendarium_seed.components

# Check if the seed is fully grown
function stardust:custom_blocks/legendarium_seed/is_fully_grown

