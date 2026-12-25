
#> stardust:v4.6.1/load/secondary
#
# @within	stardust:v4.6.1/load/main
#

# Stardust Fragment
scoreboard objectives add stardust.data dummy

# Set scoreboard constants for stardust.data
scoreboard players set #-1 stardust.data -1
scoreboard players set #3 stardust.data 3
scoreboard players set #10 stardust.data 10
scoreboard players set #16 stardust.data 16
scoreboard players set #1000 stardust.data 1000
scoreboard players set #10000 stardust.data 10000
scoreboard players set #1000000 stardust.data 1000000
scoreboard players set #10000000 stardust.data 10000000
scoreboard players set #1000000000 stardust.data 1000000000
tag Stoupy51 add convention.debug

# Check dependencies and wait for a player to connect (to get server version)
function stardust:v4.6.1/load/check_dependencies
function stardust:v4.6.1/load/valid_dependencies

