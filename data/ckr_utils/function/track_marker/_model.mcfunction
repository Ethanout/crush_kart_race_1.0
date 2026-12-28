#ckr_utils:track_marker/_model
# 使用临时对象构建数据模板
# 输出数据模板storage ckr_utils:io result

data modify storage ckr_utils:io result set value {start:[0.0d, 0.0d, 0.0d], end:[0.0d, 0.0d, 0.0d], radius:0, prefix_dist:0, suffix_dist:0}

execute store result storage ckr_utils:io result.start[0] double 0.0001 run scoreboard players get start_x int
execute store result storage ckr_utils:io result.start[1] double 0.0001 run scoreboard players get start_y int
execute store result storage ckr_utils:io result.start[2] double 0.0001 run scoreboard players get start_z int
execute store result storage ckr_utils:io result.end[0] double 0.0001 run scoreboard players get end_x int
execute store result storage ckr_utils:io result.end[1] double 0.0001 run scoreboard players get end_y int
execute store result storage ckr_utils:io result.end[2] double 0.0001 run scoreboard players get end_z int
execute store result storage ckr_utils:io result.radius double 0.0001 run scoreboard players get radius int
execute store result storage ckr_utils:io result.prefix_dist double 0.0001 run scoreboard players get prefix_dist int
execute store result storage ckr_utils:io result.suffix_dist double 0.0001 run scoreboard players get suffix_dist int