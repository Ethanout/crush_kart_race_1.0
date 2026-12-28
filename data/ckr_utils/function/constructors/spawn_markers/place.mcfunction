#ckr_utils:constructors/spawn_markers/place
# ckr_utils:constructors/spawn_markers/_iter调用

execute unless data storage ckr_utils:io input.start[2] run return fail
execute unless data storage ckr_utils:io input.end[2] run return fail
execute unless data storage ckr_utils:io input.prefix_dist run return fail
execute unless data storage ckr_utils:io input.suffix_dist run return fail
function ckr_utils:track_marker/_proj
scoreboard players set radius int 200000
execute store result score vec_x int run data get storage vp_core:io field_center[0] 10000
execute store result score vec_y int run data get storage vp_core:io field_center[1] 10000
execute store result score vec_z int run data get storage vp_core:io field_center[2] 10000
function ckr_utils:track_marker/_shift_vec
return run execute summon marker run function ckr_utils:constructors/spawn_markers/spawn
