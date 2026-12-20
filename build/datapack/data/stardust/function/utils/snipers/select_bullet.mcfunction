
#> stardust:utils/snipers/select_bullet
#
# @executed	as the player & at current position
#
# @within	stardust:utils/snipers/right_click
#

execute if items entity @s container.* *[custom_data~{stardust:{darkium_fragment:true}}] run return run function stardust:utils/snipers/bullets/darkium_fragment
execute if items entity @s container.* *[custom_data~{stardust:{solarium_fragment:true}}] run return run function stardust:utils/snipers/bullets/solarium_fragment
execute if items entity @s container.* *[custom_data~{stardust:{legendarium_fragment:true}}] run return run function stardust:utils/snipers/bullets/legendarium_fragment
execute if items entity @s container.* *[custom_data~{stardust:{stardust_essence:true}}] run return run function stardust:utils/snipers/bullets/stardust_essence
execute if items entity @s container.* minecraft:gold_nugget run return run function stardust:utils/snipers/bullets/gold_nugget
execute if items entity @s container.* minecraft:iron_nugget run return run function stardust:utils/snipers/bullets/iron_nugget
execute if items entity @s container.* minecraft:copper_nugget run return run function stardust:utils/snipers/bullets/copper_nugget
return 0

