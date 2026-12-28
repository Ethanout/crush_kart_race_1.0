#ckr_utils:guis/track_edit/append_marker
# ckr_utils:guis/track_edit/save_button调用
# 每条有向边各存一次，端点坐标相对场地中心，里程按格保存

function ckr_utils:track_marker/_get
execute store result score vec_x int run data get storage vp_core:io field_center[0] -10000
execute store result score vec_y int run data get storage vp_core:io field_center[1] -10000
execute store result score vec_z int run data get storage vp_core:io field_center[2] -10000
function ckr_utils:track_marker/_shift_vec
function ckr_utils:track_marker/_model
data modify storage ckr_utils:io temp.marker_plates append from storage ckr_utils:io result
