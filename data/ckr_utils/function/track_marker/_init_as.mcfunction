#ckr_utils:track_marker/_init_as
# 以刚召唤的 marker 为执行者，从临时对象创建实例，失败时清理实体

tag @s add ckr_utils_track_marker
scoreboard players operation @s module_id = #ckr_utils:track_marker/ module_id
execute if function ckr_utils:track_marker/_store run return 1
kill @s
return fail
