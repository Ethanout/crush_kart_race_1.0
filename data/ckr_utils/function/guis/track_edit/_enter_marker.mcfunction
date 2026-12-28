#ckr_utils:guis/track_edit/_enter_marker
# 从 track_edit 进入路线子编辑器，传入玩家
function iframe:gui_stack/_push
data modify storage iframe:io input set value "ckr_utils:guis/marker_edit"
function iframe:_enter
