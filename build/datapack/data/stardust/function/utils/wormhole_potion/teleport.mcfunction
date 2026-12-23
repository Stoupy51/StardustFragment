
#> stardust:utils/wormhole_potion/teleport
#
# @executed	as the player & at current position
#
# @within	stardust:advancements/wormhole
#

# Teleport to selected player
scoreboard players operation #player_id stardust.data = @s stardust.wormhole
execute as @a if score @s stardust.player_id = #player_id stardust.data run tag @s add stardust.temp
execute store success score #success stardust.data run tp @s @p[tag=stardust.temp]
tag @a remove stardust.temp

# Message if the player left or died since the dialog opened
execute if score #success stardust.data matches 0 run playsound minecraft:entity.villager.no ambient @s
execute if score #success stardust.data matches 0 run return run tellraw @s {"translate":"stardust_fragment_this_player_cannot_be_reached_right_now","fallback":"[Stardust Fragment] This player cannot be reached right now.","color":"red"}

# Slow falling effect to avoid fall damage
effect give @s minecraft:slow_falling 3 255 true

# Feedback
execute at @s run particle minecraft:portal ~ ~1 ~ 1 1 1 0 2500
execute at @s run playsound stardust:wormhole_potion ambient @a[distance=..16]

# Consume one wormhole potion
clear @s *[custom_data~{stardust:{"wormhole_potion":true}}] 1

