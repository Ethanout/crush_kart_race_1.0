#ckr_utils:track_marker/set
# ckr_utils:track_marker/_new调用

tag @s add ckr_utils_track_marker
tag @s add result
scoreboard players operation @s module_id = #ckr_utils:track_marker/ module_id
execute if function ckr_utils:track_marker/_store run return 1
kill @s
return fail
