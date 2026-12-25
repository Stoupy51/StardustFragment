
#> stardust:dimensions/portals/unload_chunk
#
# @executed	as @e[type=marker,tag=stardust.portal_chunk] & at @s
#
# @within	stardust:v4.6.1/second [ as @e[type=marker,tag=stardust.portal_chunk] & at @s ]
#

# A marker summoned in a chunk still generating was out of reach of @e when the countdown was set
execute unless score @s stardust.data matches 0.. run scoreboard players set @s stardust.data 10

scoreboard players remove @s stardust.data 1
execute if score @s stardust.data matches 1.. run return 0
forceload remove ~ ~
kill @s

