#ckr_utils:_save_track
# 把正在编辑的赛道保存到脚下的新箱子
# 执行者为赛道主界面或路线界面的玩家。保存成功返回 1，否则返回失败

execute unless function ckr_utils:guis/track_edit/check_editor run return fail
return run function ckr_utils:guis/track_edit/save_button
