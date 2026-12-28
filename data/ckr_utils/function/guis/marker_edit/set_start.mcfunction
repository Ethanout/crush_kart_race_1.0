#ckr_utils:guis/marker_edit/set_start
# ckr_utils:guis/marker_edit/main调用
execute unless entity @e[tag=ckr_route_point,distance=..5] run return run tellraw @s "请靠近要设为起点的路线点（5 格内）。"
execute as @e[tag=ckr_route_point,sort=nearest,distance=..5,limit=1] run function ckr_utils:guis/marker_edit/start
tellraw @s ["黄色潜影贝是起点 ",{"selector":"@e[tag=ckr_route_start,limit=1]"}]
