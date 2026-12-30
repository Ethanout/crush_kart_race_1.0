#ckr_utils:constructors/spawn_markers/_iter
# 加载 list_markers 的第一段，更新进度 vp_progress
# 输入 storage ckr_utils:io list_markers、<markers_cnt,int> 和 storage vp_core:io field_center
# 新标记带 vp_instance 标签。加载失败时删除本批标记，出错的线段留在列表首位

execute unless data storage ckr_utils:io list_markers[0] run return run scoreboard players set vp_progress int 100
data modify storage ckr_utils:io input set from storage ckr_utils:io list_markers[0]

function ckr_utils:constructors/spawn_markers/iter/place
execute unless entity @e[tag=result,tag=ckr_utils_track_marker] run return run function ckr_utils:constructors/spawn_markers/iter/abort
data remove storage ckr_utils:io list_markers[0]
execute as @e[tag=result,limit=1] run function ckr_utils:constructors/spawn_markers/iter/accept

# 0 表示还没开始。即使算出的百分比不足 1，也要记为 1，避免下次重新分配批次编号
execute store result score stemp_remaining int run data get storage ckr_utils:io list_markers
scoreboard players operation vp_progress int = markers_cnt int
scoreboard players operation vp_progress int -= stemp_remaining int
scoreboard players operation vp_progress int *= 100 int
scoreboard players operation vp_progress int /= markers_cnt int
scoreboard players operation vp_progress int > 1 int
