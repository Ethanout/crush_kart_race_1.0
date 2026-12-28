#ckr_utils:guis/marker_edit/build/check_point
# ckr_utils:guis/marker_edit/_build调用
execute store result storage ckr_utils:io route_node.id int 1 run scoreboard players get @s ckr_route_id
function ckr_utils:guis/marker_edit/build/reachable with storage ckr_utils:io route_node
