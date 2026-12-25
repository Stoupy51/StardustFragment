
#> stardust:custom_blocks/growth_accelerator/layer_y
#
# @executed	as @e[type=item_display,tag=stardust.growth_accelerator,scores={stardust.growth_layer=-10..}] & at @s
#
# @within	stardust:custom_blocks/growth_accelerator/next_layer with storage stardust:temp growth
#
# @args		y (unknown)
#

# Loop through X axis
scoreboard players set #count_x stardust.data 21
$execute positioned ~10 ~$(y) ~10 run function stardust:custom_blocks/growth_accelerator/layer_x

