
#> stardust:custom_blocks/advanced_stardust_seed/is_fully_grown
#
# @executed	as @e[type=item,tag=stardust.drop,distance=..16]
#
# @within	stardust:custom_blocks/advanced_stardust_seed/replace_item
#

# If fully grown, drop the loot table and kill the current entity (item)
execute if score #growth_time stardust.data matches 1200.. as @p[gamemode=!spectator] run loot spawn ~ ~ ~ fish stardust:seeds/advanced_stardust_seed ~ ~ ~ mainhand
execute if score #growth_time stardust.data matches 1200.. run kill @s

