
#> stardust:dimensions/portals/clean_forceloads
#
# @executed	as @e[tag=stardust.second] & at @s
#
# @within	stardust:custom_blocks/cavern_portal/second {"dimension":"cavern"}
#			stardust:custom_blocks/celestial_portal/second {"dimension":"celestial"}
#			stardust:custom_blocks/stardust_portal/second {"dimension":"stardust"}
#			stardust:custom_blocks/stardust_dungeon_portal/second {"dimension":"dungeon"}
#			stardust:custom_blocks/ultimate_portal/second {"dimension":"ultimate"}
#
# @args		dimension (string)
#

# Worlds can hold leftover forceloads around a portal, on both sides, that no marker will ever remove: clean them once per portal
tag @s add stardust.forceloads_cleaned
execute in minecraft:overworld run forceload remove ~-50 ~-50 ~50 ~50
$execute in stardust:$(dimension) run forceload remove ~-50 ~-50 ~50 ~50

# Give back the forceloads still in use
function stardust:dimensions/ensure_built
execute at @e[tag=stardust.force_load_quarry] run forceload add ~ ~
execute at @e[type=marker,tag=stardust.portal_chunk] run forceload add ~ ~

