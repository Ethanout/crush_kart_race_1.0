#ckr_utils:constructors/spawn_markers/iter/accept
# ckr_utils:constructors/spawn_markers/advance调用
# 给新标记记下本次加载的编号，再让它所在的区块保持加载

scoreboard players operation @s ckr_marker_batch = #batch ckr_marker_batch
tag @s add vp_instance
execute at @s run function ckr_utils:guis/marker_edit/_pin
