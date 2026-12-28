#ckr_utils:guis/marker_edit/disconnect
# ckr_utils:guis/marker_edit/main调用
execute unless entity @e[tag=ckr_route_cursor] run return run tellraw @s "请先用第 2 格选择起始点。"
execute unless entity @e[tag=ckr_route_point,tag=!ckr_route_cursor,distance=..5] run return run tellraw @s "请靠近另一个路线点（5 格内）。"
execute store result storage ckr_utils:io route_pair.a int 1 run scoreboard players get @e[tag=ckr_route_cursor,limit=1] ckr_route_id
execute store result storage ckr_utils:io route_pair.b int 1 run scoreboard players get @e[tag=ckr_route_point,tag=!ckr_route_cursor,sort=nearest,distance=..5,limit=1] ckr_route_id
function ckr_utils:guis/marker_edit/remove_link with storage ckr_utils:io route_pair
