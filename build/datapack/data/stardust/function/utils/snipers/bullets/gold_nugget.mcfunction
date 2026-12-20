
#> stardust:utils/snipers/bullets/gold_nugget
#
# @executed	as the player & at current position
#
# @within	stardust:utils/snipers/select_bullet
#

advancement grant @s only stardust:visible/adventure/bullets/gold_nugget
execute unless entity @s[gamemode=creative] run clear @s minecraft:gold_nugget 1
return 7

