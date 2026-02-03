# Debug: dump the first inventory slot's full data
tellraw @s {"text":"=== Dumping inventory data ===","color":"aqua"}

# Dump slot 0's full item data
tellraw @s [{"text":"Slot 0: ","color":"yellow"},{"nbt":"Inventory[0]","entity":"@s"}]

# Dump slot 1
tellraw @s [{"text":"Slot 1: ","color":"yellow"},{"nbt":"Inventory[1]","entity":"@s"}]

# Also try to find any player_head and dump it
tellraw @s {"text":"=== Looking for player_head ===","color":"aqua"}

# Copy inventory to storage and dump first few entries
data modify storage anvil_player_head:temp inv set from entity @s Inventory
tellraw @s [{"text":"First item in storage: ","color":"green"},{"nbt":"inv[0]","storage":"anvil_player_head:temp"}]
tellraw @s [{"text":"Second item in storage: ","color":"green"},{"nbt":"inv[1]","storage":"anvil_player_head:temp"}]
tellraw @s [{"text":"Third item in storage: ","color":"green"},{"nbt":"inv[2]","storage":"anvil_player_head:temp"}]
