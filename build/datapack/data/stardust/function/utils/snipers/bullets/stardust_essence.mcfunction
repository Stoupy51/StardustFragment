
#> stardust:utils/snipers/bullets/stardust_essence
#
# @executed	as the player & at current position
#
# @within	stardust:utils/snipers/select_bullet
#

advancement grant @s only stardust:visible/adventure/bullets/stardust_essence
execute unless entity @s[gamemode=creative] run clear @s *[custom_data~{stardust:{stardust_essence:true}}] 1
return 10

