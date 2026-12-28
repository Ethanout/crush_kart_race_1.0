#ckr_utils:guis/marker_edit/build/relax
# ckr_utils:guis/marker_edit/build/pass调用
# 未设分数代表不可达，负数代表距离相加后溢出

scoreboard players set temp_pre int -1
$execute if score #$(a) ckr_route_pre matches 0.. run scoreboard players operation temp_pre int = #$(a) ckr_route_pre
execute if score temp_pre int matches 0.. run scoreboard players operation temp_pre int += @s seg_len
$execute if score temp_pre int matches 0.. unless score #$(b) ckr_route_pre <= temp_pre int run scoreboard players set temp_changed int 1
$execute if score temp_pre int matches 0.. unless score #$(b) ckr_route_pre <= temp_pre int run scoreboard players operation #$(b) ckr_route_pre = temp_pre int

scoreboard players set temp_post int -1
$execute if score #$(b) ckr_route_post matches 0.. run scoreboard players operation temp_post int = #$(b) ckr_route_post
execute if score temp_post int matches 0.. run scoreboard players operation temp_post int += @s seg_len
$execute if score temp_post int matches 0.. unless score #$(a) ckr_route_post <= temp_post int run scoreboard players set temp_changed int 1
$execute if score temp_post int matches 0.. unless score #$(a) ckr_route_post <= temp_post int run scoreboard players operation #$(a) ckr_route_post = temp_post int
