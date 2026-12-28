#ckr_utils:guis/marker_edit/pin
# 路线点或标记在自身位置调用，记录本次编辑新增的强加载区块

execute store success score stemp_pinned int run forceload add ~ ~
execute unless score stemp_pinned int matches 1 run return 0
data modify storage ckr_utils:io route_chunks append value {}
execute store result storage ckr_utils:io route_chunks[-1].x int 1 run data get entity @s Pos[0] 1
execute store result storage ckr_utils:io route_chunks[-1].z int 1 run data get entity @s Pos[2] 1
