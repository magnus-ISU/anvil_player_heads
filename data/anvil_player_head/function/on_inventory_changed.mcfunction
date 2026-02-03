# Revoke immediately so it can trigger again
advancement revoke @s only anvil_player_head:got_renamed_head

tellraw @s {"text":"[Debug] Inventory changed with player_head","color":"gray"}

# Copy entire inventory to storage for processing
data modify storage anvil_player_head:temp inventory set from entity @s Inventory

# Process each slot by checking the storage
function anvil_player_head:scan_inventory
