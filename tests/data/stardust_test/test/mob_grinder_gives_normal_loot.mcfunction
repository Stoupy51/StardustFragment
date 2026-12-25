# @template stardust_test:room
# @environment stardust_test:loaded
# @dummy ~ ~ ~
# @timeout 300
await score #stardust.loaded load.status matches 1

loot replace entity @s weapon.mainhand loot stardust:i/mob_grinder
item modify entity @s weapon.mainhand {type:"minecraft:set_count",count:2}
dummy @s use block ~2 ~-1 ~2
execute positioned ~2.5 ~.5 ~2.5 run await entity @e[type=item_display,tag=stardust.mob_grinder,distance=..0.5]
execute positioned ~2.5 ~.5 ~2.5 run scoreboard players set @n[type=item_display,tag=stardust.mob_grinder,distance=..0.5] energy.storage 1000
execute positioned ~2.5 ~.5 ~2.5 as @n[type=item_display,tag=stardust.mob_grinder,distance=..0.5] at @s positioned ^ ^ ^2 run summon minecraft:pig ~ ~ ~ {NoAI:1b,Tags:["stardust_test.ground"],DeathLootTable:"stardust:i/stardust_fragment"}
execute positioned ~2.5 ~.5 ~2.5 as @n[type=item_display,tag=stardust.mob_grinder,distance=..0.5] at @s run function stardust:custom_blocks/mob_grinder/second
await not entity @e[type=pig,tag=stardust_test.ground,distance=..16]
await delay 5
execute store result score #drops stardust_test.data if entity @e[type=item,distance=..8]
assert score #drops stardust_test.data matches 1
