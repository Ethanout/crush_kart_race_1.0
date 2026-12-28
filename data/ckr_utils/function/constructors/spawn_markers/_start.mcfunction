#ckr_utils:constructors/spawn_markers/_start
# 从 list_markers 和 field_center 开始构造，支持空路线

scoreboard players set vp_progress int 0
execute store result score markers_cnt int run data get storage ckr_utils:io list_markers
execute store result score stemp_batch int run scoreboard players add #id ckr_marker_batch 1
scoreboard players set stemp_editing int 0
