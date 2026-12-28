#ckr_utils:guis/marker_edit/cursor
# ckr_utils:guis/marker_edit/place、select、link调用

execute as @e[tag=ckr_route_cursor] run data merge entity @s {Glowing:0b}
tag @e[tag=ckr_route_cursor] remove ckr_route_cursor
tag @s add ckr_route_cursor
data merge entity @s {Glowing:1b}
