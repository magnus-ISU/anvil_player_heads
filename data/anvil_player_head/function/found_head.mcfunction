# Found a player head with custom_name at current_slot
# Macro param: current_slot

$tellraw @s {"text":"[Debug] Found player_head with custom_name at slot $(current_slot)","color":"yellow"}

# Get the custom_name
data modify storage anvil_player_head:temp custom_name set from storage anvil_player_head:temp current_item.components."minecraft:custom_name"

# Get the item count
data modify storage anvil_player_head:temp count set from storage anvil_player_head:temp current_item.count

tellraw @s [{"text":"[Debug] custom_name raw: ","color":"yellow"},{"nbt":"custom_name","storage":"anvil_player_head:temp"}]
tellraw @s [{"text":"[Debug] count: ","color":"yellow"},{"nbt":"count","storage":"anvil_player_head:temp"}]

# Extract plain text - custom_name can be a string or {"text":"name"} object
execute store success score #has_text anvil_player_head run data get storage anvil_player_head:temp custom_name.text
execute if score #has_text anvil_player_head matches 1.. run data modify storage anvil_player_head:temp player_name set from storage anvil_player_head:temp custom_name.text
execute unless score #has_text anvil_player_head matches 1.. run data modify storage anvil_player_head:temp player_name set from storage anvil_player_head:temp custom_name

tellraw @s [{"text":"[Debug] Extracted player_name: ","color":"green"},{"nbt":"player_name","storage":"anvil_player_head:temp"}]

# Store current_slot as int for do_replace
$scoreboard players set #current_slot anvil_player_head $(current_slot)

# Call do_replace
tellraw @s {"text":"[Debug] Calling do_replace...","color":"aqua"}
function anvil_player_head:do_replace
tellraw @s {"text":"[Debug] Returned from do_replace","color":"aqua"}
