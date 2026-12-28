#ckr_utils:guis/marker_edit/_restore
# 以编辑玩家为执行者，将已构建的路线还原为潜影贝和有向连线
# 按原始端点坐标合并共用点，起点由 prefix_dist = 0 的段确定

execute unless function ckr_utils:guis/marker_edit/_can_save run return fail
execute unless entity @e[tag=ckr_utils_track_marker,tag=!vp_instance] run tellraw @s "没有可还原的路线。"
execute unless entity @e[tag=ckr_utils_track_marker,tag=!vp_instance] run return fail
function ckr_utils:guis/marker_edit/clear_points
scoreboard players set temp_invalid int 0
execute as @e[tag=ckr_utils_track_marker,tag=!vp_instance] at @s run function ckr_utils:guis/marker_edit/restore/edge
execute unless entity @e[tag=ckr_route_start] run scoreboard players set temp_invalid int 1
execute if score temp_invalid int matches 1 run function ckr_utils:guis/marker_edit/clear_points
execute if score temp_invalid int matches 1 run tellraw @s "还原失败，请检查起点和区块加载状态。原标记已保留。"
execute if score temp_invalid int matches 1 run return fail
execute as @e[tag=ckr_utils_track_marker,tag=!vp_instance] run function ckr_utils:track_marker/_del
scoreboard players reset #expected ckr_route_id
tellraw @s "已还原路线。用铁剑删除点，第 2 格选中续接位置，放点后用第 4 格合流。"
return 1
