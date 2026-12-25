
#> stardust:custom_blocks/growth_accelerator/grow_layers
#
# @within	stardust:custom_blocks/growth_accelerator/second_5 1s replace [ scheduled ]
#			stardust:custom_blocks/growth_accelerator/grow_layers 1s replace [ scheduled ]
#

execute as @e[type=item_display,tag=stardust.growth_accelerator,scores={stardust.growth_layer=-10..}] at @s run function stardust:custom_blocks/growth_accelerator/next_layer
execute if entity @e[type=item_display,tag=stardust.growth_accelerator,scores={stardust.growth_layer=-10..}] run schedule function stardust:custom_blocks/growth_accelerator/grow_layers 1s replace

