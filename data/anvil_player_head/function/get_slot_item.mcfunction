# Get item at specified slot and check if it needs processing
# Macro param: current_slot

# Clear previous item data
data remove storage anvil_player_head:temp current_item

# Get the item at this slot from the copied inventory
$data modify storage anvil_player_head:temp current_item set from storage anvil_player_head:temp inventory[{Slot:$(current_slot)b}]

# Check if it's a player_head with custom_name but not yet processed with this name
execute if data storage anvil_player_head:temp current_item{id:"minecraft:player_head"} if data storage anvil_player_head:temp current_item.components."minecraft:custom_name" run function anvil_player_head:found_head with storage anvil_player_head:temp
