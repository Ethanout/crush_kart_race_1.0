#ckr_utils:guis/marker_edit/start
# ckr_utils:guis/marker_edit/place、set_start、restore/edge调用

execute as @e[tag=ckr_route_start] run data merge entity @s {Color:3b}
tag @e[tag=ckr_route_start] remove ckr_route_start
tag @s add ckr_route_start
data merge entity @s {Color:4b}
