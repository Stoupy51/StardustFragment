
#> stardust:v4.5.3/load/enumerate
#
# @within	#stardust:enumerate
#

# If current major is too low, take this whole version, so an older version's minor and patch do not stay
execute unless score #stardust.major load.status matches 4.. run scoreboard players set #stardust.patch load.status 3
execute unless score #stardust.major load.status matches 4.. run scoreboard players set #stardust.minor load.status 5
execute unless score #stardust.major load.status matches 4.. run scoreboard players set #stardust.major load.status 4

# If current minor is too low, take this minor and its patch (only if major is correct)
execute if score #stardust.major load.status matches 4 unless score #stardust.minor load.status matches 5.. run scoreboard players set #stardust.patch load.status 3
execute if score #stardust.major load.status matches 4 unless score #stardust.minor load.status matches 5.. run scoreboard players set #stardust.minor load.status 5

# If current patch is too low, set it to the current patch (only if major and minor are correct)
execute if score #stardust.major load.status matches 4 if score #stardust.minor load.status matches 5 unless score #stardust.patch load.status matches 3.. run scoreboard players set #stardust.patch load.status 3

