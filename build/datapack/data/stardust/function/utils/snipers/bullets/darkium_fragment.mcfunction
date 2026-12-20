
#> stardust:utils/snipers/bullets/darkium_fragment
#
# @executed	as the player & at current position
#
# @within	stardust:utils/snipers/select_bullet
#

advancement grant @s only stardust:visible/adventure/bullets/darkium_fragment
execute unless entity @s[gamemode=creative] run clear @s *[custom_data~{stardust:{darkium_fragment:true}}] 1
return 16

