#ckr_utils:constructors/spawn_markers/set/copy
# ckr_utils:constructors/spawn_markers/set调用
# 每个构造器只在创建时复制一次路线，切换当前赛道不会影响已开始的批次

$data modify storage ckr_utils:io marker_batches.b$(batch) set from storage ckr_game:io list_tracks[0].marker_plates
