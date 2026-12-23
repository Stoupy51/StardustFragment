
#> stardust:custom_blocks/_drop/find
#
# @executed	at @s
#
# @within	stardust:custom_blocks/stardust_core/destroy {host:"minecraft:diamond_block"}
#			stardust:custom_blocks/stardust_block/destroy {host:"minecraft:lapis_block"}
#			stardust:custom_blocks/awakened_stardust_block/destroy {host:"minecraft:redstone_block"}
#			stardust:custom_blocks/legendarium_block/destroy {host:"minecraft:emerald_block"}
#			stardust:custom_blocks/solarium_block/destroy {host:"minecraft:gold_block"}
#			stardust:custom_blocks/darkium_block/destroy {host:"minecraft:netherite_block"}
#			stardust:custom_blocks/compressed_cobblestone/destroy {host:"minecraft:cobbled_deepslate"}
#			stardust:custom_blocks/double_compressed_cobblestone/destroy {host:"minecraft:cobbled_deepslate"}
#			stardust:custom_blocks/triple_compressed_cobblestone/destroy {host:"minecraft:cobbled_deepslate"}
#			stardust:custom_blocks/quadruple_compressed_cobblestone/destroy {host:"minecraft:cobbled_deepslate"}
#			stardust:custom_blocks/quintuple_compressed_cobblestone/destroy {host:"minecraft:obsidian"}
#			stardust:custom_blocks/sextuple_compressed_cobblestone/destroy {host:"minecraft:obsidian"}
#			stardust:custom_blocks/septuple_compressed_cobblestone/destroy {host:"minecraft:obsidian"}
#			stardust:custom_blocks/octuple_compressed_cobblestone/destroy {host:"minecraft:obsidian"}
#			stardust:custom_blocks/stardust_frame/destroy {host:"minecraft:lapis_block"}
#			stardust:custom_blocks/awakened_stardust_frame/destroy {host:"minecraft:redstone_block"}
#			stardust:custom_blocks/ultimate_frame/destroy {host:"minecraft:crying_obsidian"}
#			stardust:custom_blocks/stardust_cable/destroy {host:"minecraft:player_head"}
#			stardust:custom_blocks/awakened_stardust_cable/destroy {host:"minecraft:player_head"}
#			stardust:custom_blocks/ultimate_cable/destroy {host:"minecraft:player_head"}
#			stardust:custom_blocks/stardust_battery/destroy {host:"minecraft:warped_hyphae"}
#			stardust:custom_blocks/awakened_stardust_battery/destroy {host:"minecraft:crimson_hyphae"}
#			stardust:custom_blocks/ultimate_battery/destroy {host:"minecraft:crying_obsidian"}
#			stardust:custom_blocks/stardust_solar_panel/destroy {host:"minecraft:daylight_detector"}
#			stardust:custom_blocks/awakened_stardust_solar_panel/destroy {host:"minecraft:daylight_detector"}
#			stardust:custom_blocks/legendarium_solar_panel/destroy {host:"minecraft:daylight_detector"}
#			stardust:custom_blocks/solarium_solar_panel/destroy {host:"minecraft:daylight_detector"}
#			stardust:custom_blocks/darkium_solar_panel/destroy {host:"minecraft:daylight_detector"}
#			stardust:custom_blocks/ultimate_solar_panel/destroy {host:"minecraft:daylight_detector"}
#			stardust:custom_blocks/quarry_lv1/destroy {host:"minecraft:barrel"}
#			stardust:custom_blocks/quarry_lv2/destroy {host:"minecraft:barrel"}
#			stardust:custom_blocks/quarry_lv3/destroy {host:"minecraft:barrel"}
#			stardust:custom_blocks/quarry_lv4/destroy {host:"minecraft:barrel"}
#			stardust:custom_blocks/quarry_lv5/destroy {host:"minecraft:barrel"}
#			stardust:custom_blocks/cavern_portal/destroy {host:"minecraft:cobbled_deepslate"}
#			stardust:custom_blocks/celestial_portal/destroy {host:"minecraft:iron_block"}
#			stardust:custom_blocks/stardust_portal/destroy {host:"minecraft:lapis_block"}
#			stardust:custom_blocks/stardust_dungeon_portal/destroy {host:"minecraft:red_nether_bricks"}
#			stardust:custom_blocks/ultimate_portal/destroy {host:"minecraft:crying_obsidian"}
#			stardust:custom_blocks/growth_accelerator/destroy {host:"minecraft:diamond_block"}
#			stardust:custom_blocks/mob_grinder/destroy {host:"minecraft:redstone_block"}
#			stardust:custom_blocks/nether_star_generator/destroy {host:"minecraft:furnace"}
#			stardust:custom_blocks/advanced_furnace_generator/destroy {host:"minecraft:furnace"}
#			stardust:custom_blocks/stardust_furnace_generator/destroy {host:"minecraft:furnace"}
#			stardust:custom_blocks/awakened_stardust_furnace_generator/destroy {host:"minecraft:furnace"}
#			stardust:custom_blocks/life_crystal_block/destroy {host:"minecraft:glass"}
#			stardust:custom_blocks/diamond_seed/destroy {host:"minecraft:moss_carpet"}
#			stardust:custom_blocks/advanced_diamond_seed/destroy {host:"minecraft:moss_carpet"}
#			stardust:custom_blocks/stardust_seed/destroy {host:"minecraft:moss_carpet"}
#			stardust:custom_blocks/advanced_stardust_seed/destroy {host:"minecraft:moss_carpet"}
#			stardust:custom_blocks/elite_stardust_seed/destroy {host:"minecraft:moss_carpet"}
#			stardust:custom_blocks/legendarium_seed/destroy {host:"minecraft:moss_carpet"}
#			stardust:custom_blocks/solarium_seed/destroy {host:"minecraft:moss_carpet"}
#			stardust:custom_blocks/darkium_seed/destroy {host:"minecraft:moss_carpet"}
#			stardust:custom_blocks/cobblestone_miner_lv1/destroy {host:"minecraft:cobbled_deepslate"}
#			stardust:custom_blocks/cobblestone_miner_lv2/destroy {host:"minecraft:cobbled_deepslate"}
#			stardust:custom_blocks/cobblestone_miner_lv3/destroy {host:"minecraft:cobbled_deepslate"}
#			stardust:custom_blocks/cobblestone_miner_lv4/destroy {host:"minecraft:cobbled_deepslate"}
#			stardust:custom_blocks/cobblestone_miner_lv5/destroy {host:"minecraft:cobbled_deepslate"}
#			stardust:custom_blocks/cobblestone_miner_lv6/destroy {host:"minecraft:cobbled_deepslate"}
#			stardust:custom_blocks/cobblestone_miner_lv7/destroy {host:"minecraft:cobbled_deepslate"}
#			stardust:custom_blocks/cobblestone_miner_lv8/destroy {host:"minecraft:cobbled_deepslate"}
#			stardust:custom_blocks/quarry_creative/destroy {host:"minecraft:barrel"}
#
# @args		host (string)
#

# The nearest item of the host, else the stack of an explosion since the last check, 2 ticks ago
$execute as @n[type=item,nbt={Item:{id:"$(host)"}},nbt=!{Item:{components:{"minecraft:custom_data":{}}}},distance=..1] run return run function stardust:custom_blocks/_drop/take_one
$execute as @n[type=item,nbt={Age:0s,Item:{id:"$(host)"}},nbt=!{Item:{components:{"minecraft:custom_data":{}}}},distance=..16] run return run function stardust:custom_blocks/_drop/take_one
$execute as @n[type=item,nbt={Age:1s,Item:{id:"$(host)"}},nbt=!{Item:{components:{"minecraft:custom_data":{}}}},distance=..16] run return run function stardust:custom_blocks/_drop/take_one

