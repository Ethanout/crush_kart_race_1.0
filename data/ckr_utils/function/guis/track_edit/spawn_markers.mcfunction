#ckr_utils:guis/track_edit/spawn_markers
# ckr_utils:guis/track_edit/_spawn_track调用
# 赛道构造器会占用 input，读取缓存并在结束后恢复输入

execute unless data storage ckr_utils:io temp_track.marker_plates[0] run return 0
data modify storage ckr_utils:io list_markers set from storage ckr_utils:io temp_track.marker_plates
function ckr_utils:constructors/spawn_markers/_start
# 在加载前记录应有段数，防止错误模板回滚后误保存为空路线
scoreboard players operation #expected ckr_route_id = markers_cnt int
scoreboard players set stemp_editing int 1
function ckr_utils:constructors/spawn_markers/_iter_all
scoreboard players set stemp_editing int 0
data modify storage ckr_utils:io input set from storage ckr_utils:io temp_track
execute if data storage ckr_utils:io list_markers[0] run return fail
return 1
