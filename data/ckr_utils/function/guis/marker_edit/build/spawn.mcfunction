#ckr_utils:guis/marker_edit/build/spawn
# ckr_utils:guis/marker_edit/build/bake调用
execute unless function ckr_utils:track_marker/_init_as run return fail
execute at @s run function ckr_utils:guis/marker_edit/pin
return 1
