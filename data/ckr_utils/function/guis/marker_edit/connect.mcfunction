#ckr_utils:guis/marker_edit/connect
# ckr_utils:guis/marker_edit/main调用
execute unless entity @e[tag=ckr_route_cursor] run return run tellraw @s "请先用第 2 格选择起始点。"
execute unless entity @e[tag=ckr_route_point,tag=!ckr_route_cursor,distance=..5] run return run tellraw @s "请靠近另一个路线点（5 格内）。"
execute as @e[tag=ckr_route_point,tag=!ckr_route_cursor,sort=nearest,distance=..5,limit=1] run function ckr_utils:guis/marker_edit/link
tellraw @s ["已连接到 ",{"selector":"@e[tag=ckr_route_cursor,limit=1]"}]
