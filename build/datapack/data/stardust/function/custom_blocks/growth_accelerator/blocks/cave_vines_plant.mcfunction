
#> stardust:custom_blocks/growth_accelerator/blocks/cave_vines_plant
#
# @executed	as @e[type=item_display,tag=stardust.growth_accelerator,scores={stardust.growth_layer=-10..}] & at @s
#
# @within	stardust:custom_blocks/growth_accelerator/layer_z
#

execute if block ~ ~ ~ cave_vines_plant[berries=false] run return run setblock ~ ~ ~ cave_vines_plant[berries=true] strict

