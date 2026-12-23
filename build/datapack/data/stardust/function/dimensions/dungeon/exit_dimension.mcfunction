
#> stardust:dimensions/dungeon/exit_dimension
#
# @executed	at @s
#
# @within	stardust:v4.6.0/second [ at @s ]
#

# Remove is_in_dungeon tag and change to survival mode
tag @s remove stardust.is_in_dungeon
gamemode survival @s[gamemode=adventure]

# Remove bossbar just in case
bossbar set stardust:stardust_guardian players

