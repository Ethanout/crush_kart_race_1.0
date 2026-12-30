#ckr_utils:guis/track_edit/spawn_track/spawn_markers
# ckr_utils:guis/track_edit/_spawn_track调用
# 构造器会用 input 逐段读入数据。加载完路线后恢复整份赛道，供后续构造器使用

execute unless data storage ckr_utils:io temp_track.marker_plates[0] run return 0

scoreboard players set vp_progress int 0
data modify storage ckr_utils:io list_markers set from storage ckr_utils:io temp_track.marker_plates
execute store result score markers_cnt int run data get storage ckr_utils:io list_markers

# 解构时用 #expected 核对场上的标记数，避免只还原出一部分路线
scoreboard players operation #expected ckr_route_id = markers_cnt int
function ckr_utils:constructors/spawn_markers/_start
function ckr_utils:constructors/spawn_markers/_iter_all
tag @e[tag=vp_instance] remove vp_instance

data modify storage ckr_utils:io input set from storage ckr_utils:io temp_track
execute if data storage ckr_utils:io list_markers[0] run return fail
return 1
