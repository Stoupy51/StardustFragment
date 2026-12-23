# @template stardust_test:room
# @environment stardust_test:two_players
# @dummy ~ ~ ~
# @timeout 300
await score #stardust.loaded load.status matches 1

# The loader dummy is the only other player of this batch
scoreboard players set loader stardust.player_id 777
loot replace entity @s weapon.mainhand loot stardust:i/wormhole_potion
execute at @s run function stardust:utils/wormhole_potion/right_click
assert not chat "No other players are currently connected" @s
assert data storage stardust:temp dialog.actions[{action:{command:"trigger stardust.wormhole set 777"}}]

# What the button runs, then the reward function since a dummy fires no tick advancement
trigger stardust.wormhole set 777
execute at @s run function stardust:advancements/wormhole
assert not items entity @s weapon.mainhand *
execute at loader run assert entity @s[distance=..1]
