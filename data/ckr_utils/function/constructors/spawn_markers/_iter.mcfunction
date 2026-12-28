#ckr_utils:constructors/spawn_markers/_iter
# 构造一条线段。列表元素为相对场地中心的 track_marker 模板

execute unless data storage ckr_utils:io list_markers[0] run return run scoreboard players set vp_progress int 100
data modify storage ckr_utils:io input set from storage ckr_utils:io list_markers[0]
execute unless function ckr_utils:constructors/spawn_markers/place run return run function ckr_utils:constructors/spawn_markers/abort
data remove storage ckr_utils:io list_markers[0]

execute store result score stemp_remaining int run data get storage ckr_utils:io list_markers
scoreboard players operation vp_progress int = markers_cnt int
scoreboard players operation vp_progress int -= stemp_remaining int
scoreboard players operation vp_progress int *= 100 int
scoreboard players operation vp_progress int /= markers_cnt int
scoreboard players operation vp_progress int > 1 int
