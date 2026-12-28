#ckr_utils:guis/marker_edit/place
# ckr_utils:guis/marker_edit/main调用，新放置的潜影贝为执行者

execute if entity @e[tag=ckr_utils_track_marker,tag=!vp_instance] run tellraw @p "请先使用第 7 格，把已构建的路线还原为潜影贝。"
execute if entity @e[tag=ckr_utils_track_marker,tag=!vp_instance] run return run kill @s
execute store result score x int run data get entity @s Pos[0] 10000
execute store result score y int run data get entity @s Pos[1] 10000
execute store result score z int run data get entity @s Pos[2] 10000
function ckr_utils:guis/marker_edit/register
execute unless entity @e[tag=ckr_route_start] run function ckr_utils:guis/marker_edit/start
execute if entity @e[tag=ckr_route_cursor] run return run function ckr_utils:guis/marker_edit/link
function ckr_utils:guis/marker_edit/cursor
