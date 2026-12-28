#ckr_utils:constructors/spawn_markers/abort
# ckr_utils:constructors/spawn_markers/_iter调用
# 只撤销本批实例，保留失败条目供编辑器定位

execute as @e[tag=ckr_utils_track_marker] if score @s ckr_marker_batch = stemp_batch int run function ckr_utils:track_marker/_del
tellraw @a [{"text":"路线加载失败，请检查线段模板及 48 格长度限制。出错段起点 ","color":"red"},{"nbt":"list_markers[0].start","storage":"ckr_utils:io"}]
scoreboard players set vp_progress int 100
return fail
