
#> stardust:mobs/stoupy/rescue
#
# @executed	at @s
#
# @within	stardust:mobs/stoupy/second
#

# A column without any ground, as between End islands, has no surface: join the nearest player instead
execute positioned over world_surface unless block ~ ~-1 ~ #minecraft:air run return run tp @s ~ ~ ~
tp @s @p[gamemode=!spectator,distance=..200]

