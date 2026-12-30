#ckr_utils:constructors/spawn_markers/iter/abort
# ckr_utils:constructors/spawn_markers/_iter调用
# 删掉这次加载的标记。列表里剩下的第一段就是出错的那段

execute as @e[tag=ckr_utils_track_marker] if score @s ckr_marker_batch = #batch ckr_marker_batch run function ckr_utils:track_marker/_del
tellraw @a [{"text":"路线加载失败，请检查线段模板和 48 格长度限制，出错段起点为 ","color":"red"},{"nbt":"list_markers[0].start","storage":"ckr_utils:io"}]
scoreboard players set vp_progress int 100
return fail
