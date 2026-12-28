#ckr_utils:guis/marker_edit/_clear
# 切换赛道、退出主编辑器时清理编辑数据及本次编辑新增的强加载

function ckr_utils:guis/marker_edit/clear_points
execute as @e[tag=ckr_utils_track_marker,tag=!vp_instance] run function ckr_utils:track_marker/_del
scoreboard players reset #expected ckr_route_id
execute if data storage ckr_utils:io route_chunks[-1] run function ckr_utils:guis/marker_edit/release with storage ckr_utils:io route_chunks[-1]
