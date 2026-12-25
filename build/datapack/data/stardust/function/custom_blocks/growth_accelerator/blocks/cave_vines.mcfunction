
#> stardust:custom_blocks/growth_accelerator/blocks/cave_vines
#
# @executed	as @e[type=item_display,tag=stardust.growth_accelerator,scores={stardust.growth_layer=-10..}] & at @s
#
# @within	stardust:custom_blocks/growth_accelerator/layer_z
#

execute if block ~ ~ ~ cave_vines[age=25] run return 0
execute if block ~ ~ ~ cave_vines[age=24] run return run setblock ~ ~ ~ cave_vines[age=25] strict
execute if block ~ ~ ~ cave_vines[age=23] run return run setblock ~ ~ ~ cave_vines[age=24] strict
execute if block ~ ~ ~ cave_vines[age=22] run return run setblock ~ ~ ~ cave_vines[age=23] strict
execute if block ~ ~ ~ cave_vines[age=21] run return run setblock ~ ~ ~ cave_vines[age=22] strict
execute if block ~ ~ ~ cave_vines[age=20] run return run setblock ~ ~ ~ cave_vines[age=21] strict
execute if block ~ ~ ~ cave_vines[age=19] run return run setblock ~ ~ ~ cave_vines[age=20] strict
execute if block ~ ~ ~ cave_vines[age=18] run return run setblock ~ ~ ~ cave_vines[age=19] strict
execute if block ~ ~ ~ cave_vines[age=17] run return run setblock ~ ~ ~ cave_vines[age=18] strict
execute if block ~ ~ ~ cave_vines[age=16] run return run setblock ~ ~ ~ cave_vines[age=17] strict
execute if block ~ ~ ~ cave_vines[age=15] run return run setblock ~ ~ ~ cave_vines[age=16] strict
execute if block ~ ~ ~ cave_vines[age=14] run return run setblock ~ ~ ~ cave_vines[age=15] strict
execute if block ~ ~ ~ cave_vines[age=13] run return run setblock ~ ~ ~ cave_vines[age=14] strict
execute if block ~ ~ ~ cave_vines[age=12] run return run setblock ~ ~ ~ cave_vines[age=13] strict
execute if block ~ ~ ~ cave_vines[age=11] run return run setblock ~ ~ ~ cave_vines[age=12] strict
execute if block ~ ~ ~ cave_vines[age=10] run return run setblock ~ ~ ~ cave_vines[age=11] strict
execute if block ~ ~ ~ cave_vines[age=9] run return run setblock ~ ~ ~ cave_vines[age=10] strict
execute if block ~ ~ ~ cave_vines[age=8] run return run setblock ~ ~ ~ cave_vines[age=9] strict
execute if block ~ ~ ~ cave_vines[age=7] run return run setblock ~ ~ ~ cave_vines[age=8] strict
execute if block ~ ~ ~ cave_vines[age=6] run return run setblock ~ ~ ~ cave_vines[age=7] strict
execute if block ~ ~ ~ cave_vines[age=5] run return run setblock ~ ~ ~ cave_vines[age=6] strict
execute if block ~ ~ ~ cave_vines[age=4] run return run setblock ~ ~ ~ cave_vines[age=5] strict
execute if block ~ ~ ~ cave_vines[age=3] run return run setblock ~ ~ ~ cave_vines[age=4] strict
execute if block ~ ~ ~ cave_vines[age=2] run return run setblock ~ ~ ~ cave_vines[age=3] strict
execute if block ~ ~ ~ cave_vines[age=1] run return run setblock ~ ~ ~ cave_vines[age=2] strict
execute if block ~ ~ ~ cave_vines[age=0] run return run setblock ~ ~ ~ cave_vines[age=1] strict

