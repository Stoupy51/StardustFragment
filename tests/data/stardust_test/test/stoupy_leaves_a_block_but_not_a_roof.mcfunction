# @template stardust_test:room
# @environment stardust_test:loaded
# @dummy ~ ~ ~
# @timeout 300
await score #stardust.loaded load.status matches 1

setblock ~2 ~3 ~2 minecraft:stone
summon minecraft:wolf ~2.5 ~ ~2.5 {NoAI:1b,PersistenceRequired:1b,Tags:["stardust_test.stoupy"]}
execute as @n[type=wolf,tag=stardust_test.stoupy] at @s run function stardust:mobs/stoupy/second
execute positioned ~2.5 ~ ~2.5 run assert entity @e[type=wolf,tag=stardust_test.stoupy,distance=..0.5]

# The ceiling of the room is the highest block of the column
fill ~2 ~ ~2 ~2 ~1 ~2 minecraft:stone
execute as @n[type=wolf,tag=stardust_test.stoupy] at @s run function stardust:mobs/stoupy/second
execute positioned ~2.5 ~6 ~2.5 run assert entity @e[type=wolf,tag=stardust_test.stoupy,distance=..0.5]
