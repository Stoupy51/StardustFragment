
# @template stardust_test:room
# @environment stardust_test:loaded
# @dummy ~ ~ ~
# @timeout 300
await score #stardust.loaded load.status matches 1

loot replace entity @s weapon.mainhand loot stardust:i/stardust_sniper
loot replace entity @s hotbar.1 loot stardust:i/legendarium_fragment
loot replace entity @s hotbar.2 loot stardust:i/solarium_fragment
loot replace entity @s hotbar.3 loot stardust:i/darkium_fragment
dummy @s use
await items entity @s weapon.mainhand *[minecraft:damage=1]
assert entity @s[advancements={stardust:visible/adventure/bullets/darkium_fragment=true}]
assert items entity @s hotbar.1 *[custom_data~{stardust:{legendarium_fragment:true}}]
assert items entity @s hotbar.2 *[custom_data~{stardust:{solarium_fragment:true}}]
assert not items entity @s container.* *[custom_data~{stardust:{darkium_fragment:true}}]

