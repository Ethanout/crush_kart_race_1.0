#ckr_vehicles:_get_track_info
# 获取赛道路线信息
# 输入coord{<x,int,1w>,<y,int,1w>,<z,int,1w>}: 载具当前位置
# 输出vec{<vec_x,int,1w>,<vec_y,int,1w>,<vec_z,int,1w>}: 赛道路线上到当前位置最近的点
# 输出fvec{<fvec_x,int,1w>,<fvec_y,int,1w>,<fvec_z,int,1w>}: 沿着当前路线的前进方向，单位向量
# 输出<res,int,10000w>: 当前位置占总路线的进度估计，区间[0,1]以内
# 传入执行位置，保证与载具当前位置相同
# 传入世界实体为执行者

scoreboard players set stemp_min int 2147483647
scoreboard players set stemp_vx int 0
scoreboard players set stemp_vy int 0
scoreboard players set stemp_vz int 0
scoreboard players set stemp_fx int 0
scoreboard players set stemp_fy int 0
scoreboard players set stemp_fz int 0
scoreboard players set stemp_dist int 0
scoreboard players set stemp_total int 0
execute as @e[tag=ckr_utils_track_marker,distance=..32] run function ckr_vehicles:get_track_info

scoreboard players operation vec_x int = stemp_vx int
scoreboard players operation vec_y int = stemp_vy int
scoreboard players operation vec_z int = stemp_vz int
scoreboard players operation fvec_x int = stemp_fx int
scoreboard players operation fvec_y int = stemp_fy int
scoreboard players operation fvec_z int = stemp_fz int

execute store result score res int run compute default float {"type":"mul","inputs":[100000000.0,{"type":"div","left":{"type":"from_int","input":{"type":"score","target":{"type":"fixed","name":"stemp_dist"},"score":"int"}},"right":{"type":"from_int","input":{"type":"score","target":{"type":"fixed","name":"stemp_total"},"score":"int"}}}]}
scoreboard players operation res int > 0 int
scoreboard players operation res int < 100000000 int