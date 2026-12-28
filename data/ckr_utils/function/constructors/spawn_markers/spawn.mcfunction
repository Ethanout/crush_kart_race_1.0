#ckr_utils:constructors/spawn_markers/spawn
# ckr_utils:constructors/spawn_markers/place调用

execute unless function ckr_utils:track_marker/_init_as run return fail
scoreboard players operation @s ckr_marker_batch = stemp_batch int
execute if score stemp_editing int matches 1 at @s run function ckr_utils:guis/marker_edit/pin
execute unless score stemp_editing int matches 1 run tag @s add vp_instance
return 1
