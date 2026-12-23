# @template stardust_test:room
# @environment stardust_test:dungeon_exit
# @dummy ~ ~ ~
# @timeout 200
await score #stardust.loaded load.status matches 1

# Ward 26.3 has no stardust:dungeon level to travel to, so the player is only marked as inside, as after a death in there
function stardust:dimensions/dungeon/enter_dimension
assert entity @s[gamemode=adventure,tag=stardust.is_in_dungeon]

await entity @s[gamemode=survival,tag=!stardust.is_in_dungeon]
