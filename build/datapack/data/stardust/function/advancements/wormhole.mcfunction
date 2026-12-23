
#> stardust:advancements/wormhole
#
# @executed	as the player & at current position
#
# @within	advancement stardust:technical/wormhole
#

# Revoke advancement, teleport and reset score
advancement revoke @s only stardust:technical/wormhole
execute if items entity @s weapon.* *[custom_data~{stardust:{wormhole_potion:true}}] run function stardust:utils/wormhole_potion/teleport
scoreboard players set @s stardust.wormhole 0

