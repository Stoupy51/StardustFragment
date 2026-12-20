
# @template stardust_test:room
# @environment stardust_test:portal_countdown_end
# @dummy ~ ~ ~
# @timeout 300
await score #stardust.loaded load.status matches 1

loot replace entity @s weapon.mainhand loot stardust:i/cavern_portal
item modify entity @s weapon.mainhand {type:"minecraft:set_count",count:2}
dummy @s use block ~2 ~-1 ~2
execute positioned ~2.5 ~.5 ~2.5 run await entity @e[type=item_display,tag=stardust.cavern_portal,distance=..0.5]
execute positioned ~2.5 ~.5 ~2.5 as @n[type=item_display,tag=stardust.cavern_portal,distance=..0.5] run scoreboard players operation @s energy.storage = @s energy.max_storage
tp @s ~2.5 ~1 ~2.5
await entity @s[nbt={Dimension:"stardust:cavern"}]
assert score @s stardust.teleported matches 1

await delay 120
assert entity @s[nbt={Dimension:"stardust:cavern"}]
assert score @s stardust.teleported matches 1
