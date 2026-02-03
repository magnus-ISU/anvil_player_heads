# Check current slot index
# Copy current slot data to temp
execute store result storage anvil_player_head:temp current_slot byte 1 run scoreboard players get #slot anvil_player_head

# Get item at this slot
function anvil_player_head:get_slot_item with storage anvil_player_head:temp

# Increment and continue if under 41
scoreboard players add #slot anvil_player_head 1
execute if score #slot anvil_player_head matches ..40 run function anvil_player_head:scan_loop
