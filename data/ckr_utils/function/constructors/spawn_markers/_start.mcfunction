#ckr_utils:constructors/spawn_markers/_start
# 给本次加载分配批次编号，出错时只删除同一批生成的标记

scoreboard players add #batch ckr_marker_batch 1
scoreboard players set vp_progress int 1
