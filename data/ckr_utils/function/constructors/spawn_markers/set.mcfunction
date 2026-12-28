#ckr_utils:constructors/spawn_markers/set
# ckr_utils:constructors/spawn_markers/_new调用

execute store result score @s vp_progress run data get storage ckr_utils:io input.vp_progress
data modify entity @s data.list_markers set value []
data modify entity @s data.list_markers set from storage ckr_utils:io input.list_markers
execute store result score @s markers_cnt run data get storage ckr_utils:io input.markers_cnt
data modify entity @s data.field_center set from storage ckr_utils:io input.field_center

# 获取模块编号
scoreboard players operation @s module_id = #ckr_utils:constructors/spawn_markers/ module_id
