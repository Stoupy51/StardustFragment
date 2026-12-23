
#> stardust:dimensions/portals/load_destination
#
# @executed	in stardust:cavern
#
# @within	stardust:custom_blocks/cavern_portal/second [ in stardust:cavern ]
#			stardust:custom_blocks/cavern_portal/second [ in minecraft:overworld ]
#			stardust:custom_blocks/celestial_portal/second [ in stardust:celestial ]
#			stardust:custom_blocks/celestial_portal/second [ in minecraft:overworld ]
#			stardust:custom_blocks/stardust_portal/second [ in stardust:stardust ]
#			stardust:custom_blocks/stardust_portal/second [ in minecraft:overworld ]
#			stardust:custom_blocks/stardust_dungeon_portal/second [ in stardust:dungeon ]
#			stardust:custom_blocks/stardust_dungeon_portal/second [ in minecraft:overworld ]
#			stardust:custom_blocks/ultimate_portal/second [ in stardust:ultimate ]
#			stardust:custom_blocks/ultimate_portal/second [ in minecraft:overworld ]
#

execute positioned ~-48 0 ~-48 run function stardust:dimensions/portals/load_chunk
execute positioned ~-48 0 ~-32 run function stardust:dimensions/portals/load_chunk
execute positioned ~-48 0 ~-16 run function stardust:dimensions/portals/load_chunk
execute positioned ~-48 0 ~0 run function stardust:dimensions/portals/load_chunk
execute positioned ~-48 0 ~16 run function stardust:dimensions/portals/load_chunk
execute positioned ~-48 0 ~32 run function stardust:dimensions/portals/load_chunk
execute positioned ~-48 0 ~48 run function stardust:dimensions/portals/load_chunk
execute positioned ~-32 0 ~-48 run function stardust:dimensions/portals/load_chunk
execute positioned ~-32 0 ~-32 run function stardust:dimensions/portals/load_chunk
execute positioned ~-32 0 ~-16 run function stardust:dimensions/portals/load_chunk
execute positioned ~-32 0 ~0 run function stardust:dimensions/portals/load_chunk
execute positioned ~-32 0 ~16 run function stardust:dimensions/portals/load_chunk
execute positioned ~-32 0 ~32 run function stardust:dimensions/portals/load_chunk
execute positioned ~-32 0 ~48 run function stardust:dimensions/portals/load_chunk
execute positioned ~-16 0 ~-48 run function stardust:dimensions/portals/load_chunk
execute positioned ~-16 0 ~-32 run function stardust:dimensions/portals/load_chunk
execute positioned ~-16 0 ~-16 run function stardust:dimensions/portals/load_chunk
execute positioned ~-16 0 ~0 run function stardust:dimensions/portals/load_chunk
execute positioned ~-16 0 ~16 run function stardust:dimensions/portals/load_chunk
execute positioned ~-16 0 ~32 run function stardust:dimensions/portals/load_chunk
execute positioned ~-16 0 ~48 run function stardust:dimensions/portals/load_chunk
execute positioned ~0 0 ~-48 run function stardust:dimensions/portals/load_chunk
execute positioned ~0 0 ~-32 run function stardust:dimensions/portals/load_chunk
execute positioned ~0 0 ~-16 run function stardust:dimensions/portals/load_chunk
execute positioned ~0 0 ~0 run function stardust:dimensions/portals/load_chunk
execute positioned ~0 0 ~16 run function stardust:dimensions/portals/load_chunk
execute positioned ~0 0 ~32 run function stardust:dimensions/portals/load_chunk
execute positioned ~0 0 ~48 run function stardust:dimensions/portals/load_chunk
execute positioned ~16 0 ~-48 run function stardust:dimensions/portals/load_chunk
execute positioned ~16 0 ~-32 run function stardust:dimensions/portals/load_chunk
execute positioned ~16 0 ~-16 run function stardust:dimensions/portals/load_chunk
execute positioned ~16 0 ~0 run function stardust:dimensions/portals/load_chunk
execute positioned ~16 0 ~16 run function stardust:dimensions/portals/load_chunk
execute positioned ~16 0 ~32 run function stardust:dimensions/portals/load_chunk
execute positioned ~16 0 ~48 run function stardust:dimensions/portals/load_chunk
execute positioned ~32 0 ~-48 run function stardust:dimensions/portals/load_chunk
execute positioned ~32 0 ~-32 run function stardust:dimensions/portals/load_chunk
execute positioned ~32 0 ~-16 run function stardust:dimensions/portals/load_chunk
execute positioned ~32 0 ~0 run function stardust:dimensions/portals/load_chunk
execute positioned ~32 0 ~16 run function stardust:dimensions/portals/load_chunk
execute positioned ~32 0 ~32 run function stardust:dimensions/portals/load_chunk
execute positioned ~32 0 ~48 run function stardust:dimensions/portals/load_chunk
execute positioned ~48 0 ~-48 run function stardust:dimensions/portals/load_chunk
execute positioned ~48 0 ~-32 run function stardust:dimensions/portals/load_chunk
execute positioned ~48 0 ~-16 run function stardust:dimensions/portals/load_chunk
execute positioned ~48 0 ~0 run function stardust:dimensions/portals/load_chunk
execute positioned ~48 0 ~16 run function stardust:dimensions/portals/load_chunk
execute positioned ~48 0 ~32 run function stardust:dimensions/portals/load_chunk
execute positioned ~48 0 ~48 run function stardust:dimensions/portals/load_chunk

# Restart the countdown of every chunk of the area, including those another portal loaded
execute positioned ~ 0 ~ run scoreboard players set @e[type=marker,tag=stardust.portal_chunk,distance=..90] stardust.data 10

