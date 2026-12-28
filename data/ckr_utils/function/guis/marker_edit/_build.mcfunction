#ckr_utils:guis/marker_edit/_build
# 以编辑玩家为执行者，将当前闭合有向路线烘焙为标记
# 首个点为起终点，允许任意多处分叉和合流。失败保留编辑点和有效连线

execute as @e[tag=ckr_route_new,type=shulker] at @s run function ckr_utils:guis/marker_edit/place
execute if entity @e[tag=ckr_utils_track_marker,tag=!vp_instance] run tellraw @s "已构建路线。请先用第 7 格还原，再修改。"
execute if entity @e[tag=ckr_utils_track_marker,tag=!vp_instance] run return fail
execute unless entity @e[tag=ckr_route_start] run tellraw @s "请放置第一个点，或用第 5 格指定起点。"
execute unless entity @e[tag=ckr_route_start] run return fail

scoreboard players set temp_invalid int 0
execute as @e[tag=ckr_route_link] run function ckr_utils:guis/marker_edit/build/prepare with entity @s data
execute if score temp_invalid int matches 1 run return fail
execute unless entity @e[tag=ckr_route_link] run tellraw @s "请先连接路线点，再用第 4 格连回起点。"
execute unless entity @e[tag=ckr_route_link] run return fail

# 以起点为源，同时求正向和反向最短路。只有起点的初始距离为 0
scoreboard players reset * ckr_route_pre
scoreboard players reset * ckr_route_post
execute store result storage ckr_utils:io route_node.id int 1 run scoreboard players get @e[tag=ckr_route_start,limit=1] ckr_route_id
function ckr_utils:guis/marker_edit/build/seed with storage ckr_utils:io route_node
execute store result score temp_passes int if entity @e[tag=ckr_route_point]
function ckr_utils:guis/marker_edit/build/pass
execute as @e[tag=ckr_route_point] run function ckr_utils:guis/marker_edit/build/check_point
execute if score temp_invalid int matches 1 run return fail

# 全部通过才生成实例。若里程溢出或实体生成失败，撤销本批新标记
execute as @e[tag=ckr_route_link] run function ckr_utils:guis/marker_edit/build/bake with entity @s data
execute if score temp_invalid int matches 1 run return run function ckr_utils:guis/marker_edit/build/rollback
execute store result score #expected ckr_route_id if entity @e[tag=ckr_route_link]
function ckr_utils:guis/marker_edit/clear_points
tellraw @s ["路线构建完成，共 ",{"score":{"name":"#expected","objective":"ckr_route_id"}}," 段。返回主编辑器，用第 5 格保存。"]
return 1
