
#> stardust:mobs/display/start_dying
#
# @executed	as @e[type=item_display,tag=...] & at @s
#
# @within	stardust:mobs/loop/display
#

# Tag as dying model to avoid looping
tag @s add stardust.dying_model
tag @s remove stardust.mob_model

# Peaceful removes monsters without killing them, which gives no boss reward
execute store result score #difficulty stardust.data run difficulty
execute store success score #vanished stardust.data if score #difficulty stardust.data matches 0 unless data storage stardust:temp entity_data.Health

# Set dyed color to red
data modify entity @s item.components."minecraft:dyed_color" set value [1.0,0.5,0.5]

# Set transformation data
data modify entity @s transformation.left_rotation set value [0.0f,0.0f,0.7f,0.7f]
data modify entity @s transformation.translation[0] set value -0.7f
data modify entity @s interpolation_duration set value 8
data modify entity @s start_interpolation set value 0
data modify entity @s teleport_duration set value 20

# Schedule removal after 20 ticks
scoreboard players set @s stardust.data 20
schedule function stardust:mobs/display/remove_dying_entity 1t append

# If Stoupy, run death function
execute if entity @s[tag=stardust.stoupy] run function stardust:mobs/stoupy/death

# If Stardust Pillar, run death function
execute if entity @s[tag=stardust.stardust_pillar] run function stardust:mobs/stardust_pillar/death

# If Stardust Guardian, run death function
execute if entity @s[tag=stardust.stardust_guardian] run function stardust:mobs/stardust_guardian/death

# If Ultimate Dragon, run death function
execute if entity @s[tag=stardust.ultimate_dragon] run function stardust:mobs/ultimate_dragon/death

