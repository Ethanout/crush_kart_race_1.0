#ckr_utils:guis/marker_edit/build/rollback
# ckr_utils:guis/marker_edit/_build调用，进入构建前已确认场上没有编辑器标记
execute as @e[tag=ckr_utils_track_marker,tag=!vp_instance] run function ckr_utils:track_marker/_del
tellraw @s "构建失败，请检查路线总长和区块加载状态。已保留编辑点。"
return fail
