#ckr_utils:guis/marker_edit/restore/edge
# ckr_utils:guis/marker_edit/_restore调用

scoreboard players operation x int = @s start_x
scoreboard players operation y int = @s start_y
scoreboard players operation z int = @s start_z
function ckr_utils:guis/marker_edit/restore/point
execute if score @s prefix_dist matches 0 as @e[tag=ckr_route_match,limit=1] run function ckr_utils:guis/marker_edit/start
execute store result storage ckr_utils:io route_pair.a int 1 run scoreboard players get @e[tag=ckr_route_match,limit=1] ckr_route_id

scoreboard players operation x int = @s end_x
scoreboard players operation y int = @s end_y
scoreboard players operation z int = @s end_z
function ckr_utils:guis/marker_edit/restore/point
execute store result storage ckr_utils:io route_pair.b int 1 run scoreboard players get @e[tag=ckr_route_match,limit=1] ckr_route_id
tag @e[tag=ckr_route_match] remove ckr_route_match
function ckr_utils:guis/marker_edit/add_link with storage ckr_utils:io route_pair
