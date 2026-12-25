# @template stardust_test:room
# @environment stardust_test:boss_death
# @dummy ~ ~ ~
# @timeout 400
await score #stardust.loaded load.status matches 1

execute positioned ~2.5 ~ ~2.5 run function stardust:mobs/stardust_guardian/summon
await delay 30
damage @n[type=skeleton,tag=stardust.stardust_guardian,distance=..16] 100000 minecraft:lava
await entity @e[type=item_display,tag=stardust.stardust_guardian,tag=stardust.dying_model,distance=..32]
assert items entity @s container.* *[custom_data~{stardust:{awakened_stardust_block:true}}]

clear @s
execute positioned ~2.5 ~ ~2.5 run function stardust:mobs/stardust_pillar/summon
await delay 30
kill @n[type=vex,tag=stardust.stardust_pillar,distance=..16]
await entity @e[type=item_display,tag=stardust.stardust_pillar,tag=stardust.dying_model,distance=..32]
assert items entity @s container.* *
