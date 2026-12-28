#ckr_utils:track_marker/set_operation
# ckr_utils:track_marker/_store调用

# 保存整段向量供投影使用，避免先把方向量化到 1w 再乘段长
scoreboard players operation @s delta_x = vec_x int
scoreboard players operation @s delta_y = vec_y int
scoreboard players operation @s delta_z = vec_z int
scoreboard players operation @s fvec_x = uvec_x int
scoreboard players operation @s fvec_y = uvec_y int
scoreboard players operation @s fvec_z = uvec_z int

# pre_dist 对齐标记中点。全长使用原段长，保留奇数长度的末位
scoreboard players operation @s seg_len = stemp_seg_len int
scoreboard players operation @s half_len = stemp_seg_len int
scoreboard players operation @s half_len /= 2 int
scoreboard players operation @s pre_dist = prefix_dist int
scoreboard players operation @s pre_dist += @s half_len
scoreboard players operation @s total_dist = stemp_total_dist int

# 让 distance 选择器按三维中点筛选。先平分差值，避免两端大坐标相加溢出
scoreboard players operation vec_x int /= 2 int
scoreboard players operation vec_y int /= 2 int
scoreboard players operation vec_z int /= 2 int
execute store result storage math:io xyz[0] double 0.0001 run scoreboard players operation vec_x int += start_x int
execute store result storage math:io xyz[1] double 0.0001 run scoreboard players operation vec_y int += start_y int
execute store result storage math:io xyz[2] double 0.0001 run scoreboard players operation vec_z int += start_z int
data modify entity @s Pos set from storage math:io xyz
