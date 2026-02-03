# Scan through inventory slots 0-40 looking for player heads with item_name
# We'll check each slot index

# Initialize slot counter
scoreboard players set #slot anvil_player_head 0

# Run the loop
function anvil_player_head:scan_loop
