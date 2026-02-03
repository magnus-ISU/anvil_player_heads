# Found a player head with custom_name at current_slot
# Macro param: current_slot

# Get the custom_name
data modify storage anvil_player_head:temp custom_name set from storage anvil_player_head:temp current_item.components."minecraft:custom_name"

# Get the item count
data modify storage anvil_player_head:temp count set from storage anvil_player_head:temp current_item.count

# Extract plain text - custom_name can be a string or {"text":"name"} object
execute store success score #has_text anvil_player_head run data get storage anvil_player_head:temp custom_name.text
execute if score #has_text anvil_player_head matches 1.. run data modify storage anvil_player_head:temp player_name set from storage anvil_player_head:temp custom_name.text
execute unless score #has_text anvil_player_head matches 1.. run data modify storage anvil_player_head:temp player_name set from storage anvil_player_head:temp custom_name

# Store current_slot as int for do_replace
$scoreboard players set #current_slot anvil_player_head $(current_slot)

# Call do_replace
function anvil_player_head:do_replace
