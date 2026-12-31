#ckr_utils:constructors/spawn_markers/set
# ckr_utils:constructors/spawn_markers/_new调用

execute store result score @s vp_progress run data get storage ckr_utils:io input.vp_progress
execute store result entity @s data.batch int 1 run scoreboard players add #next ckr_marker_batch 1
function ckr_utils:constructors/spawn_markers/set/copy with entity @s data
execute store result score @s markers_cnt run data get storage ckr_utils:io input.markers_cnt
data modify entity @s data.field_center set from storage ckr_utils:io input.field_center

scoreboard players operation @s module_id = #ckr_utils:constructors/spawn_markers/ module_id
