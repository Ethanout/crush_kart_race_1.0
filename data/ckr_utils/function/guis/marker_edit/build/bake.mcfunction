#ckr_utils:guis/marker_edit/build/bake
# ckr_utils:guis/marker_edit/_build调用
# 必须经过 A → B 的最短里程 = 起点到 A 的最短距离 + 段长 + B 到起点的最短距离

scoreboard players operation start_x int = @s start_x
scoreboard players operation end_x int = @s end_x
scoreboard players operation start_y int = @s start_y
scoreboard players operation end_y int = @s end_y
scoreboard players operation start_z int = @s start_z
scoreboard players operation end_z int = @s end_z
$scoreboard players operation prefix_dist int = #$(a) ckr_route_pre
$scoreboard players operation suffix_dist int = #$(b) ckr_route_post
scoreboard players set radius int 200000
execute store success score temp_baked int run execute summon marker run function ckr_utils:guis/marker_edit/build/spawn
execute unless score temp_baked int matches 1 run scoreboard players set temp_invalid int 1
