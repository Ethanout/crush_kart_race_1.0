#ckr_utils:track_marker/init
# 初始化track_marker模块

scoreboard objectives add start_x dummy
scoreboard objectives add start_y dummy
scoreboard objectives add start_z dummy
scoreboard objectives add end_x dummy
scoreboard objectives add end_y dummy
scoreboard objectives add end_z dummy
scoreboard objectives add radius dummy
scoreboard objectives add prefix_dist dummy
scoreboard objectives add suffix_dist dummy

# 实例缓存，随端点和里程一起更新
scoreboard objectives add delta_x dummy
scoreboard objectives add delta_y dummy
scoreboard objectives add delta_z dummy
scoreboard objectives add seg_len dummy
scoreboard objectives add half_len dummy
scoreboard objectives add pre_dist dummy
scoreboard objectives add total_dist dummy
scoreboard objectives add fvec_x dummy
scoreboard objectives add fvec_y dummy
scoreboard objectives add fvec_z dummy

function ckr_utils:track_marker/init_operation
