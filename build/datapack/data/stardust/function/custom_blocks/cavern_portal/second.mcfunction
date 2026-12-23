
#> stardust:custom_blocks/cavern_portal/second
#
# @executed	as @e[tag=stardust.second] & at @s
#
# @within	stardust:custom_blocks/second
#

execute unless entity @s[tag=stardust.forceloads_cleaned] run function stardust:dimensions/portals/clean_forceloads {"dimension":"cavern"}

# Energy checks
execute if score @s[tag=!stardust.infinite_energy] energy.storage < @s stardust.energy_rate run return 0
scoreboard players operation @s[tag=!stardust.infinite_energy] energy.storage -= @s stardust.energy_rate

# Particles
particle soul ~ ~2 ~ 0.25 1 0.25 0.05 5

# If there is a player standing on the portal, handle it
scoreboard players set #teleporting stardust.data 0
execute positioned ~ ~1 ~ as @a[distance=..1] at @s run function stardust:dimensions/portals/handle_player {"portal":"cavern_portal"}
execute if score #teleporting stardust.data matches 1 if dimension minecraft:overworld in stardust:cavern run function stardust:dimensions/portals/load_destination
execute if score #teleporting stardust.data matches 1 if dimension stardust:cavern in minecraft:overworld run function stardust:dimensions/portals/load_destination

