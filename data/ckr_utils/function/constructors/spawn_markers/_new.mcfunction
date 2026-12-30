#ckr_utils:constructors/spawn_markers/_new
# 按构造器模板创建 spawn_markers 实例
# 输入 storage ckr_utils:io input，传入整份赛道数据时请改用 _from_track
# 输出 @e[tag=result,limit=1] 为新构造器

tag @e[tag=result] remove result
summon marker 0 0 0 {Tags:["vp_constructor", "spawn_markers", "result"], CustomName:"spawn_markers"}
execute as @e[tag=result,limit=1] run function ckr_utils:constructors/spawn_markers/set
