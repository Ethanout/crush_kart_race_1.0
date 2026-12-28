#ckr_utils:guis/marker_edit/build/prepare
# ckr_utils:guis/marker_edit/_build调用
# 失去端点的边随删点一同移除。其余边保存端点快照和 1w 倍率的三维长度

$execute unless entity @e[tag=ckr_route_point,scores={ckr_route_id=$(a)}] run return run kill @s
$execute unless entity @e[tag=ckr_route_point,scores={ckr_route_id=$(b)}] run return run kill @s
$scoreboard players operation @s start_x = @e[tag=ckr_route_point,scores={ckr_route_id=$(a)},limit=1] x
$scoreboard players operation @s end_x = @e[tag=ckr_route_point,scores={ckr_route_id=$(b)},limit=1] x
scoreboard players operation vec_x int = @s end_x
scoreboard players operation vec_x int -= @s start_x
$scoreboard players operation @s start_y = @e[tag=ckr_route_point,scores={ckr_route_id=$(a)},limit=1] y
$scoreboard players operation @s end_y = @e[tag=ckr_route_point,scores={ckr_route_id=$(b)},limit=1] y
scoreboard players operation vec_y int = @s end_y
scoreboard players operation vec_y int -= @s start_y
$scoreboard players operation @s start_z = @e[tag=ckr_route_point,scores={ckr_route_id=$(a)},limit=1] z
$scoreboard players operation @s end_z = @e[tag=ckr_route_point,scores={ckr_route_id=$(b)},limit=1] z
scoreboard players operation vec_z int = @s end_z
scoreboard players operation vec_z int -= @s start_z
execute store result score @s seg_len run compute default float {type:"round",input:"math:vec/_norm_len"}
execute if score @s seg_len matches 1..480000 run return 1
scoreboard players set temp_invalid int 1
$tellraw @a {text:"路线 #$(a) → #$(b) 长度无效。端点不能重合，单段最多 48 格，请断开后补点。",color:"red"}
