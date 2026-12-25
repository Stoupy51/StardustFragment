
#> stardust:custom_blocks/growth_accelerator/next_layer
#
# @executed	as @e[type=item_display,tag=stardust.growth_accelerator,scores={stardust.growth_layer=-10..}] & at @s
#
# @within	stardust:custom_blocks/growth_accelerator/grow_layers [ as @e[type=item_display,tag=stardust.growth_accelerator,scores={stardust.growth_layer=-10..}] & at @s ]
#

execute store result storage stardust:temp growth.y int 1 run scoreboard players get @s stardust.growth_layer
scoreboard players remove @s stardust.growth_layer 1
function stardust:custom_blocks/growth_accelerator/layer_y with storage stardust:temp growth

