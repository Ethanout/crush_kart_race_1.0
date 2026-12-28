#ckr_utils:guis/marker_edit/select
# ckr_utils:guis/marker_edit/main调用
execute unless entity @e[tag=ckr_route_point,distance=..5] run return run tellraw @s "请靠近要选中的路线点（5 格内）。"
execute as @e[tag=ckr_route_point,sort=nearest,distance=..5,limit=1] run function ckr_utils:guis/marker_edit/cursor
tellraw @s ["接下来从这里连线 ",{"selector":"@e[tag=ckr_route_cursor,limit=1]"}]
