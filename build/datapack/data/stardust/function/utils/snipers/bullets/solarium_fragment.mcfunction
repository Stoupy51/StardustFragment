
#> stardust:utils/snipers/bullets/solarium_fragment
#
# @executed	as the player & at current position
#
# @within	stardust:utils/snipers/select_bullet
#

advancement grant @s only stardust:visible/adventure/bullets/solarium_fragment
execute unless entity @s[gamemode=creative] run clear @s *[custom_data~{stardust:{solarium_fragment:true}}] 1
return 16

