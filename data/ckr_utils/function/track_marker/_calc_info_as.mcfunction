#ckr_utils:track_marker/_calc_info_as
# 计算载具当前位置在当前 track_marker 实例上的路程信息
# 输入coord{<x,int,1w>,<y,int,1w>,<z,int,1w>} 为载具位置，执行位置与其相同，执行者为标记
# 输出<res,int> 为点到有限线段的距离是否小于 radius，命中为 1，超界为 0
# 输出<cur_dist,int,1w> 为最近点相对标记中点的有向里程，前半段为负
# 输出<pre_dist,int,1w> 为起点沿本段到中点的最短里程
# 输出<total_dist,int,1w> 为必须经过本段的最短全程
# 输出vec{<vec_x,int,1w>,<vec_y,int,1w>,<vec_z,int,1w>} 为本段上离载具最近的点
# 输出fvec{<fvec_x,int,1w>,<fvec_y,int,1w>,<fvec_z,int,1w>} 为前进方向单位向量

# 先按段起点 A 计算 s = clamp((P-A)·AB / |AB|, 0, |AB|)，再求 Q = A + AB * s / |AB|
execute store result score cur_dist int run compute default float ckr_utils:track_marker/_along
execute store result score vec_x int run compute default integer ckr_utils:track_marker/_vec_x
execute store result score vec_y int run compute default integer ckr_utils:track_marker/_vec_y
execute store result score vec_z int run compute default integer ckr_utils:track_marker/_vec_z
execute store result score sstemp_offset int run compute default float ckr_utils:track_marker/_distance
execute store success score res int if score sstemp_offset int < @s radius

# 转成以中点为原点的里程，载具端使用 pre_dist + cur_dist
scoreboard players operation cur_dist int -= @s half_len
scoreboard players operation pre_dist int = @s pre_dist
scoreboard players operation total_dist int = @s total_dist
scoreboard players operation fvec_x int = @s fvec_x
scoreboard players operation fvec_y int = @s fvec_y
scoreboard players operation fvec_z int = @s fvec_z
