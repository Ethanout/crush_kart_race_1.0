#ckr_utils:track_marker/_store
# 用临时对象更新赛道标记和投影缓存，输入执行实体
# 校验通过后才写入实例，避免无效编辑覆盖原线段

execute unless score radius int matches 1.. run return fail
execute unless score prefix_dist int matches 0.. run return fail
execute unless score suffix_dist int matches 0.. run return fail
scoreboard players operation vec_x int = end_x int
scoreboard players operation vec_y int = end_y int
scoreboard players operation vec_z int = end_z int
scoreboard players operation vec_x int -= start_x int
scoreboard players operation vec_y int -= start_y int
scoreboard players operation vec_z int -= start_z int
execute if score vec_x int matches 0 if score vec_y int matches 0 if score vec_z int matches 0 run return fail

function math:vec/_norm
execute store result score stemp_seg_len int run compute default float {type:"round",input:{type:"storage",storage:"math:io",path:"sstemp_len"}}
execute unless score stemp_seg_len int matches 1..480000 run return fail
scoreboard players operation stemp_total_dist int = prefix_dist int
scoreboard players operation stemp_total_dist int += stemp_seg_len int
scoreboard players operation stemp_total_dist int += suffix_dist int
execute if score stemp_total_dist int <= prefix_dist int run return fail

scoreboard players operation @s start_x = start_x int
scoreboard players operation @s start_y = start_y int
scoreboard players operation @s start_z = start_z int
scoreboard players operation @s end_x = end_x int
scoreboard players operation @s end_y = end_y int
scoreboard players operation @s end_z = end_z int
scoreboard players operation @s radius = radius int
scoreboard players operation @s prefix_dist = prefix_dist int
scoreboard players operation @s suffix_dist = suffix_dist int

function ckr_utils:track_marker/set_operation
return 1
