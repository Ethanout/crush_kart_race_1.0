#ckr_utils:guis/marker_edit/restore/spawn
# ckr_utils:guis/marker_edit/restore/point调用

tag @s add ckr_route_match
data modify entity @s Pos set from storage math:io xyz
function ckr_utils:guis/marker_edit/register
