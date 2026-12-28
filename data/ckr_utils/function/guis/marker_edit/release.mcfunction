#ckr_utils:guis/marker_edit/release
# ckr_utils:guis/marker_edit/_clear调用

$forceload remove $(x) $(z)
data remove storage ckr_utils:io route_chunks[-1]
execute if data storage ckr_utils:io route_chunks[-1] run function ckr_utils:guis/marker_edit/release with storage ckr_utils:io route_chunks[-1]
