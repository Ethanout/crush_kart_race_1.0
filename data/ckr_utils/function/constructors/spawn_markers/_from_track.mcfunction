#ckr_utils:constructors/spawn_markers/_from_track
# 游戏构造阶段调用，传入当前赛道 storage ckr_utils:io input 与 storage vp_core:io field_center
# 输出带有 vp_constructor、spawn_markers、result 标签的构造器，空赛道跳过

tag @e[tag=result] remove result
execute unless data storage ckr_utils:io input.marker_plates[0] run return fail
data modify storage ckr_utils:io list_markers set from storage ckr_utils:io input.marker_plates
execute store result score markers_cnt int run data get storage ckr_utils:io list_markers
scoreboard players set vp_progress int 0
function ckr_utils:constructors/spawn_markers/_model
data modify storage ckr_utils:io input set from storage ckr_utils:io result
function ckr_utils:constructors/spawn_markers/_new
