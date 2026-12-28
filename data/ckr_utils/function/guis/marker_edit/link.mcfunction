#ckr_utils:guis/marker_edit/link
# ckr_utils:guis/marker_edit/place、connect调用，传入目标潜影贝

execute store result storage ckr_utils:io route_pair.a int 1 run scoreboard players get @e[tag=ckr_route_cursor,limit=1] ckr_route_id
execute store result storage ckr_utils:io route_pair.b int 1 run scoreboard players get @s ckr_route_id
function ckr_utils:guis/marker_edit/add_link with storage ckr_utils:io route_pair
function ckr_utils:guis/marker_edit/cursor
