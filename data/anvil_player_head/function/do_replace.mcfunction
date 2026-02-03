# Replace the head with one that has the profile set

tellraw @s {"text":"[Debug] === do_replace ENTERED ===","color":"gold"}
tellraw @s [{"text":"[Debug] current_slot: ","color":"yellow"},{"score":{"name":"#current_slot","objective":"anvil_player_head"}}]
tellraw @s [{"text":"[Debug] player_name: ","color":"yellow"},{"nbt":"player_name","storage":"anvil_player_head:temp"}]

# Call the appropriate slot replacer based on scoreboard
execute if score #current_slot anvil_player_head matches 0 run function anvil_player_head:replace/slot0 with storage anvil_player_head:temp
execute if score #current_slot anvil_player_head matches 1 run function anvil_player_head:replace/slot1 with storage anvil_player_head:temp
execute if score #current_slot anvil_player_head matches 2 run function anvil_player_head:replace/slot2 with storage anvil_player_head:temp
execute if score #current_slot anvil_player_head matches 3 run function anvil_player_head:replace/slot3 with storage anvil_player_head:temp
execute if score #current_slot anvil_player_head matches 4 run function anvil_player_head:replace/slot4 with storage anvil_player_head:temp
execute if score #current_slot anvil_player_head matches 5 run function anvil_player_head:replace/slot5 with storage anvil_player_head:temp
execute if score #current_slot anvil_player_head matches 6 run function anvil_player_head:replace/slot6 with storage anvil_player_head:temp
execute if score #current_slot anvil_player_head matches 7 run function anvil_player_head:replace/slot7 with storage anvil_player_head:temp
execute if score #current_slot anvil_player_head matches 8 run function anvil_player_head:replace/slot8 with storage anvil_player_head:temp
execute if score #current_slot anvil_player_head matches 9 run function anvil_player_head:replace/slot9 with storage anvil_player_head:temp
execute if score #current_slot anvil_player_head matches 10 run function anvil_player_head:replace/slot10 with storage anvil_player_head:temp
execute if score #current_slot anvil_player_head matches 11 run function anvil_player_head:replace/slot11 with storage anvil_player_head:temp
execute if score #current_slot anvil_player_head matches 12 run function anvil_player_head:replace/slot12 with storage anvil_player_head:temp
execute if score #current_slot anvil_player_head matches 13 run function anvil_player_head:replace/slot13 with storage anvil_player_head:temp
execute if score #current_slot anvil_player_head matches 14 run function anvil_player_head:replace/slot14 with storage anvil_player_head:temp
execute if score #current_slot anvil_player_head matches 15 run function anvil_player_head:replace/slot15 with storage anvil_player_head:temp
execute if score #current_slot anvil_player_head matches 16 run function anvil_player_head:replace/slot16 with storage anvil_player_head:temp
execute if score #current_slot anvil_player_head matches 17 run function anvil_player_head:replace/slot17 with storage anvil_player_head:temp
execute if score #current_slot anvil_player_head matches 18 run function anvil_player_head:replace/slot18 with storage anvil_player_head:temp
execute if score #current_slot anvil_player_head matches 19 run function anvil_player_head:replace/slot19 with storage anvil_player_head:temp
execute if score #current_slot anvil_player_head matches 20 run function anvil_player_head:replace/slot20 with storage anvil_player_head:temp
execute if score #current_slot anvil_player_head matches 21 run function anvil_player_head:replace/slot21 with storage anvil_player_head:temp
execute if score #current_slot anvil_player_head matches 22 run function anvil_player_head:replace/slot22 with storage anvil_player_head:temp
execute if score #current_slot anvil_player_head matches 23 run function anvil_player_head:replace/slot23 with storage anvil_player_head:temp
execute if score #current_slot anvil_player_head matches 24 run function anvil_player_head:replace/slot24 with storage anvil_player_head:temp
execute if score #current_slot anvil_player_head matches 25 run function anvil_player_head:replace/slot25 with storage anvil_player_head:temp
execute if score #current_slot anvil_player_head matches 26 run function anvil_player_head:replace/slot26 with storage anvil_player_head:temp
execute if score #current_slot anvil_player_head matches 27 run function anvil_player_head:replace/slot27 with storage anvil_player_head:temp
execute if score #current_slot anvil_player_head matches 28 run function anvil_player_head:replace/slot28 with storage anvil_player_head:temp
execute if score #current_slot anvil_player_head matches 29 run function anvil_player_head:replace/slot29 with storage anvil_player_head:temp
execute if score #current_slot anvil_player_head matches 30 run function anvil_player_head:replace/slot30 with storage anvil_player_head:temp
execute if score #current_slot anvil_player_head matches 31 run function anvil_player_head:replace/slot31 with storage anvil_player_head:temp
execute if score #current_slot anvil_player_head matches 32 run function anvil_player_head:replace/slot32 with storage anvil_player_head:temp
execute if score #current_slot anvil_player_head matches 33 run function anvil_player_head:replace/slot33 with storage anvil_player_head:temp
execute if score #current_slot anvil_player_head matches 34 run function anvil_player_head:replace/slot34 with storage anvil_player_head:temp
execute if score #current_slot anvil_player_head matches 35 run function anvil_player_head:replace/slot35 with storage anvil_player_head:temp
execute if score #current_slot anvil_player_head matches 40 run function anvil_player_head:replace/slot40 with storage anvil_player_head:temp

tellraw @s {"text":"[Debug] === do_replace END ===","color":"gold"}
