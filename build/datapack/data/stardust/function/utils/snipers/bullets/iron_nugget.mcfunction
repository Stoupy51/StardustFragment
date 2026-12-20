
#> stardust:utils/snipers/bullets/iron_nugget
#
# @executed	as the player & at current position
#
# @within	stardust:utils/snipers/select_bullet
#

advancement grant @s only stardust:visible/adventure/bullets/iron_nugget
execute unless entity @s[gamemode=creative] run clear @s minecraft:iron_nugget 1
return 4

