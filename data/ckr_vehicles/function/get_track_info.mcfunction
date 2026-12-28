#ckr_vehicles:get_track_info
# ckr_vehicles:_get_track_info调用

# assert ckr_utils:track_marker/_calc_info_as:
# 计算载具当前位置在当前track_marker实例上的路程信息
# 输入coord{<x,int,1w>,<y,int,1w>,<z,int,1w>}: 载具当前位置
# 输出<res,int>: 是否在范围内?1:0
# 输出<cur_dist,int,1w>: 当前位置投影到当前track_marker实例上的里程(可以是负数)
# 输出<pre_dist,int,1w>: 当前track_marker实例维护的, 之前所有track_marker的总里程
# 输出<total_dist,int,1w>: 当前track_marker所在赛道的总里程
# 输出vec{<vec_x,int,1w>,<vec_y,int,1w>,<vec_z,int,1w>}: 赛道路线上到当前位置最近的点
# 输出fvec{<fvec_x,int,1w>,<fvec_y,int,1w>,<fvec_z,int,1w>}: 沿着当前路线的前进方向，单位向量
# 传入执行位置，保证与载具当前位置相同
# 传入track_marker实例为执行者

function ckr_utils:track_marker/_calc_info_as
execute if score res int matches 0 run return fail

# 计算偏移向量长度:length(vec_x-x,vec_y-y,vec_z-z)
execute store result score stemp_len int run compute default float {\
	"type":"length",\
	"inputs":[\
		{\
			"type":"sub",\
			"left":{"type":"from_int","input":{"type":"score","target":{"type":"fixed","name":"x"},"score":"int"}},\
			"right":{"type":"from_int","input":{"type":"score","target":{"type":"fixed","name":"vec_x"},"score":"int"}}\
		},\
		{\
			"type":"sub",\
			"left":{"type":"from_int","input":{"type":"score","target":{"type":"fixed","name":"y"},"score":"int"}},\
			"right":{"type":"from_int","input":{"type":"score","target":{"type":"fixed","name":"vec_y"},"score":"int"}}\
		},\
		{\
			"type":"sub",\
			"left":{"type":"from_int","input":{"type":"score","target":{"type":"fixed","name":"z"},"score":"int"}},\
			"right":{"type":"from_int","input":{"type":"score","target":{"type":"fixed","name":"vec_z"},"score":"int"}}\
		}\
	]\
}
execute if score stemp_len int >= stemp_min int run return fail
scoreboard players operation stemp_min int = stemp_len int

# 结算给输出信息

# 结算里程
scoreboard players operation stemp_dist int = cur_dist int
scoreboard players operation stemp_dist int += pre_dist int
scoreboard players operation stemp_total int = total_dist int

# 结算向量
scoreboard players operation stemp_vx int = vec_x int
scoreboard players operation stemp_vy int = vec_y int
scoreboard players operation stemp_vz int = vec_z int
scoreboard players operation stemp_fx int = fvec_x int
scoreboard players operation stemp_fy int = fvec_y int
scoreboard players operation stemp_fz int = fvec_z int