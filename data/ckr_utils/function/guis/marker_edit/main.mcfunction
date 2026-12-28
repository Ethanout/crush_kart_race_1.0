#ckr_utils:guis/marker_edit/main
# iframe 每刻以玩家为执行者调用

data modify storage iframe:io inv set from entity @s Inventory
execute unless data storage iframe:io inv[{Slot:8b}].components."minecraft:custom_data"{button:8b} run return run function ckr_utils:guis/marker_edit/exit
scoreboard players set update_gui int 0
execute unless data storage iframe:io inv[{Slot:0b}].components."minecraft:custom_data"{button:0b} run scoreboard players set update_gui int 1
execute unless data storage iframe:io inv[{Slot:1b}].components."minecraft:custom_data"{button:1b} run scoreboard players set update_gui int 1
execute unless data storage iframe:io inv[{Slot:2b}].components."minecraft:custom_data"{button:2b} run scoreboard players set update_gui int 1
execute unless data storage iframe:io inv[{Slot:3b}].components."minecraft:custom_data"{button:3b} run scoreboard players set update_gui int 1
execute unless data storage iframe:io inv[{Slot:4b}].components."minecraft:custom_data"{button:4b} run scoreboard players set update_gui int 1
execute unless data storage iframe:io inv[{Slot:5b}].components."minecraft:custom_data"{button:5b} run scoreboard players set update_gui int 1
execute unless data storage iframe:io inv[{Slot:6b}].components."minecraft:custom_data"{button:6b} run scoreboard players set update_gui int 1
execute unless data storage iframe:io inv[{Slot:7b}].components."minecraft:custom_data"{button:7b} run scoreboard players set update_gui int 1
execute if score update_gui int matches 1 run function ckr_utils:guis/marker_edit/items

execute as @e[type=shulker,tag=ckr_route_new] at @s run function ckr_utils:guis/marker_edit/place
execute unless score @s iframe_crc_state matches 1 run return 0
data modify storage iframe:io sel set value {}
data modify storage iframe:io sel set from entity @s SelectedItem
execute if data storage iframe:io sel.components."minecraft:custom_data"{button:1b} at @s run return run function ckr_utils:guis/marker_edit/select
execute if data storage iframe:io sel.components."minecraft:custom_data"{button:3b} at @s run return run function ckr_utils:guis/marker_edit/connect
execute if data storage iframe:io sel.components."minecraft:custom_data"{button:4b} at @s run return run function ckr_utils:guis/marker_edit/set_start
execute if data storage iframe:io sel.components."minecraft:custom_data"{button:5b} at @s run return run function ckr_utils:guis/marker_edit/_build
execute if data storage iframe:io sel.components."minecraft:custom_data"{button:6b} at @s run return run function ckr_utils:guis/marker_edit/_restore
execute if data storage iframe:io sel.components."minecraft:custom_data"{button:7b} at @s run return run function ckr_utils:guis/marker_edit/disconnect
execute if data storage iframe:io sel.components."minecraft:custom_data"{button:8b} at @s run return run function ckr_utils:guis/marker_edit/exit
