# @template stardust_test:room
# @environment stardust_test:loaded
# @dummy ~2.5 ~ ~2.5
# @timeout 300
await score #stardust.loaded load.status matches 1

# The ceiling of the room is the highest block of the column
execute as @s at @s run function stardust:advancements/consume_stoupegg
execute at @s run assert entity @e[type=wolf,tag=stardust.stoupy,distance=..1]
execute at @s store result score #wolves stardust.data if entity @e[type=wolf,tag=stardust.delayed_convert,distance=..3]
assert score #wolves stardust.data matches 20
kill @e[type=wolf,distance=..10]
