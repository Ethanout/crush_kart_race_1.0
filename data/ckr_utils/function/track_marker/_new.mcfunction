#ckr_utils:track_marker/_new
# 在有向线段的中点创建一个赛道标记
# 输入storage ckr_utils:io input，坐标与里程单位为格
# {start:[0d,64d,0d],end:[6d,72d,0d],radius:4d,prefix_dist:20d,suffix_dist:30d}
# prefix_dist 是起点到 start 的最短里程，suffix_dist 是 end 到终点的最短里程
# 闭合赛道以本圈终点为界。载具按中点搜索 32 格，完整覆盖需半段长 + radius <= 32
# 输出 @e[tag=result,limit=1]，无效模板返回失败

tag @e[tag=result] remove result
execute unless data storage ckr_utils:io input.start[2] run return fail
execute unless data storage ckr_utils:io input.end[2] run return fail
execute unless data storage ckr_utils:io input.radius run return fail
execute unless data storage ckr_utils:io input.prefix_dist run return fail
execute unless data storage ckr_utils:io input.suffix_dist run return fail
function ckr_utils:track_marker/_proj
return run execute summon marker run function ckr_utils:track_marker/set
