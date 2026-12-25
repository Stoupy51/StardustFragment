
#> stardust:custom_blocks/growth_accelerator/blocks/beetroots
#
# @executed	as @e[type=item_display,tag=stardust.growth_accelerator,scores={stardust.growth_layer=-10..}] & at @s
#
# @within	stardust:custom_blocks/growth_accelerator/layer_z
#

execute if block ~ ~ ~ beetroots[age=3] run return 0
execute if block ~ ~ ~ beetroots[age=2] run return run setblock ~ ~ ~ beetroots[age=3] strict
execute if block ~ ~ ~ beetroots[age=1] run return run setblock ~ ~ ~ beetroots[age=2] strict
execute if block ~ ~ ~ beetroots[age=0] run return run setblock ~ ~ ~ beetroots[age=1] strict

