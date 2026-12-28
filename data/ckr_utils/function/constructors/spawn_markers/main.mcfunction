#ckr_utils:constructors/spawn_markers/main
# 由游戏的 vp_constructor 调度器调用
# 实体对象主程序

function ckr_utils:constructors/spawn_markers/_get
scoreboard players set stemp_editing int 0
scoreboard players operation stemp_batch int = @s ckr_marker_batch
execute if score vp_progress int matches 0 run function ckr_utils:constructors/spawn_markers/_start
scoreboard players operation @s ckr_marker_batch = stemp_batch int
function ckr_utils:constructors/spawn_markers/_iter
function ckr_utils:constructors/spawn_markers/_store
execute if score vp_progress int matches 100 run function ckr_utils:constructors/spawn_markers/_del
