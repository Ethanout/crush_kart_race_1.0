#ckr_utils:guis/marker_edit/register
# ckr_utils:guis/marker_edit/place、restore/spawn调用
# x、y、z 保留精确坐标。潜影贝会吸附到方块，场地平移后以原始端点为准

tag @s remove ckr_route_new
tag @s add ckr_route_point
scoreboard players operation @s x = x int
scoreboard players operation @s y = y int
scoreboard players operation @s z = z int
execute store result score @s ckr_route_id store result storage ckr_utils:io route_node.id int 1 run scoreboard players add #id ckr_route_id 1
function ckr_utils:guis/marker_edit/name with storage ckr_utils:io route_node
execute at @s run function ckr_utils:guis/marker_edit/pin
