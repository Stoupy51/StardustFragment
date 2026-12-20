
#> stardust:utils/snipers/right_click
#
# @executed	as the player & at current position
#
# @within	stardust:advancements/right_click
#

# Stop if on cooldown
execute if score @s stardust.sniper_cooldown > #global_tick stardust.data run return fail

# Copy sniper data
data modify storage stardust:temp components set from entity @s SelectedItem.components
data modify storage stardust:temp sniper_data set from storage stardust:temp components."minecraft:custom_data".stardust.sniper

# Set cooldown
execute store result score @s stardust.sniper_cooldown run data get storage stardust:temp sniper_data.cooldown
scoreboard players operation @s stardust.sniper_cooldown += #global_tick stardust.data

# Get bullet damage
execute store result score #bullet_damage stardust.data run function stardust:utils/snipers/select_bullet
execute if score #bullet_damage stardust.data matches 0 if entity @s[gamemode=creative] run scoreboard players set #bullet_damage stardust.data 1
execute if score #bullet_damage stardust.data matches 0 run return run playsound minecraft:block.note_block.didgeridoo ambient @s

# Use 1 durability
data modify storage stardust:temp input set value {"amount":1,"max_damage":1,"item_model":"","slot":"weapon.mainhand"}
data modify storage stardust:temp input.max_damage set from storage stardust:temp components."minecraft:max_damage"
data modify storage stardust:temp input.item_model set from storage stardust:temp components."minecraft:item_model"
function stardust:utils/use_durability/main with storage stardust:temp input

# Shoot bullet entity
tag @s add stardust.shooter
function stardust:utils/snipers/raycast_in_your_ass with storage stardust:temp sniper_data
tag @s remove stardust.shooter

