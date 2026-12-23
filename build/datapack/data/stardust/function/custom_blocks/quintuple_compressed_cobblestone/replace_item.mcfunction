
#> stardust:custom_blocks/quintuple_compressed_cobblestone/replace_item
#
# @executed	as @e[type=item,tag=stardust.drop,distance=..16]
#
# @within	stardust:custom_blocks/quintuple_compressed_cobblestone/destroy [ as @e[type=item,tag=stardust.drop,distance=..16] ]
#

# The item destroy found or summoned for this block
tag @s remove stardust.drop

# Replace the item with the custom one
data modify entity @s Item.id set from storage stardust:items all.quintuple_compressed_cobblestone.id
data modify entity @s Item.components set from storage stardust:items all.quintuple_compressed_cobblestone.components

