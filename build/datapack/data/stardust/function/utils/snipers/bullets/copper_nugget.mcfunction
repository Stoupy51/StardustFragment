
#> stardust:utils/snipers/bullets/copper_nugget
#
# @executed	as the player & at current position
#
# @within	stardust:utils/snipers/select_bullet
#

advancement grant @s only stardust:visible/adventure/bullets/copper_nugget
execute unless entity @s[gamemode=creative] run clear @s minecraft:copper_nugget 1
return 1

