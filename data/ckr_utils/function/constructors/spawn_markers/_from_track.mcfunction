#ckr_utils:constructors/spawn_markers/_from_track
# 将当前赛道的路线段读入 spawn_markers 临时对象
# 输入 storage ckr_game:io list_tracks[0].marker_plates，坐标以 storage vp_core:io field_center 为原点
# 沿用当前场地中心。读取成功返回 1，赛道没有路线段时返回失败，临时对象保持不变

execute unless data storage ckr_game:io list_tracks[0].marker_plates[0] run return fail

data modify storage ckr_utils:io list_markers set from storage ckr_game:io list_tracks[0].marker_plates
execute store result score markers_cnt int run data get storage ckr_utils:io list_markers
scoreboard players set vp_progress int 0
return 1
