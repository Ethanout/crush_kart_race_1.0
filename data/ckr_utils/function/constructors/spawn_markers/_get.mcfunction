#ckr_utils:constructors/spawn_markers/_get
# 从构造器读出加载进度、剩余线段、总段数和场地中心
# 执行者为 spawn_markers 实例，场地中心写入 storage vp_core:io field_center

scoreboard players operation vp_progress int = @s vp_progress
data modify storage ckr_utils:io list_markers set from entity @s data.list_markers
scoreboard players operation markers_cnt int = @s markers_cnt
data modify storage vp_core:io field_center set from entity @s data.field_center
