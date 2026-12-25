# @template stardust_test:room
# @environment stardust_test:boss_vanish
# @dummy ~ ~ ~
# @timeout 300
await score #stardust.loaded load.status matches 1

execute positioned ~2.5 ~ ~2.5 run function stardust:mobs/stardust_guardian/summon
execute positioned ~2.5 ~ ~2.5 run function stardust:mobs/stardust_pillar/summon
await delay 30
assert entity @e[type=skeleton,tag=stardust.stardust_guardian,distance=..16]
assert entity @e[type=vex,tag=stardust.stardust_pillar,distance=..16]

clear @s
difficulty peaceful
await entity @e[type=item_display,tag=stardust.stardust_guardian,tag=stardust.dying_model,distance=..32]
await entity @e[type=item_display,tag=stardust.stardust_pillar,tag=stardust.dying_model,distance=..32]
assert not items entity @s container.* *
assert not entity @e[type=item,distance=..16]
