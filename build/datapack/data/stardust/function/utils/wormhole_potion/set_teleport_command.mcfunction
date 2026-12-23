
#> stardust:utils/wormhole_potion/set_teleport_command
#
# @executed	as @a[tag=!stardust.temp]
#
# @within	stardust:utils/wormhole_potion/add_to_actions with storage stardust:temp
#
# @args		player_id (unknown)
#

$data modify storage stardust:temp element.action.command set value "trigger stardust.wormhole set $(player_id)"

