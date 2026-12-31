#ckr_utils:constructors/spawn_markers/_from_track
# 比赛构建时，按当前赛道的路线段创建分批加载构造器
# 输入 storage ckr_game:io list_tracks[0].marker_plates，坐标以 storage vp_core:io field_center 为原点
# 成功后 @e[tag=result,limit=1] 为新构造器，input 改为构造器模板
# 赛道没有路线段时返回失败，不创建构造器

tag @e[tag=result] remove result
execute unless data storage ckr_game:io list_tracks[0].marker_plates[0] run return fail

data modify storage ckr_utils:io input set value {vp_progress:0, list_markers:[], markers_cnt:0, field_center:[0.0d, 0.0d, 0.0d]}
data modify storage ckr_utils:io input.list_markers set from storage ckr_game:io list_tracks[0].marker_plates
execute store result storage ckr_utils:io input.markers_cnt int 1 run data get storage ckr_utils:io input.list_markers
data modify storage ckr_utils:io input.field_center set from storage vp_core:io field_center

function ckr_utils:constructors/spawn_markers/_new
