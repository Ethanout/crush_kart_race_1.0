#ckr_utils:track_marker/_proj
# 从线段模板读取两端坐标、半径和里程，写入 int 记分板
# 输入 storage ckr_utils:io input，模板中的 1 格在记分板里记作 10000
# 缺少端点或里程时返回失败，读取成功返回 1

execute unless data storage ckr_utils:io input.start[2] run return fail
execute unless data storage ckr_utils:io input.end[2] run return fail
execute unless data storage ckr_utils:io input.prefix_dist run return fail
execute unless data storage ckr_utils:io input.suffix_dist run return fail

execute store result score start_x int run data get storage ckr_utils:io input.start[0] 10000
execute store result score start_y int run data get storage ckr_utils:io input.start[1] 10000
execute store result score start_z int run data get storage ckr_utils:io input.start[2] 10000
execute store result score end_x int run data get storage ckr_utils:io input.end[0] 10000
execute store result score end_y int run data get storage ckr_utils:io input.end[1] 10000
execute store result score end_z int run data get storage ckr_utils:io input.end[2] 10000

# 旧模板没有写 radius 时，按 20 格计算
scoreboard players set radius int 200000
execute if data storage ckr_utils:io input.radius store result score radius int run data get storage ckr_utils:io input.radius 10000

execute store result score prefix_dist int run data get storage ckr_utils:io input.prefix_dist 10000
execute store result score suffix_dist int run data get storage ckr_utils:io input.suffix_dist 10000
return 1
