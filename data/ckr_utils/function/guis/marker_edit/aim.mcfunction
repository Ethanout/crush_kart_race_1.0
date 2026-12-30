#ckr_utils:guis/marker_edit/aim
# ckr_utils:guis/marker_edit/main、_reset_selection调用
# ckr_route_pick 标记本刻瞄准的点，ckr_route_aim 标记上次高亮的点

execute as @e[tag=ckr_route_aim,tag=!ckr_route_pick] run data merge entity @s {Glowing:0b}
tag @e[tag=ckr_route_aim,tag=!ckr_route_pick] remove ckr_route_aim
execute as @e[tag=ckr_route_pick,tag=!ckr_route_aim] run data merge entity @s {Glowing:1b}
tag @e[tag=ckr_route_pick,tag=!ckr_route_aim] add ckr_route_aim
