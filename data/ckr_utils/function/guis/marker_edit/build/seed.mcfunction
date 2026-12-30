#ckr_utils:guis/marker_edit/build/seed
# ckr_utils:guis/marker_edit/_build调用
# 从起点到自己是 0 格。其他点的路程还没算出来

execute as @e[tag=ckr_route_start,limit=1] run scoreboard players set @s prefix_dist 0
execute as @e[tag=ckr_route_start,limit=1] run scoreboard players set @s suffix_dist 0
