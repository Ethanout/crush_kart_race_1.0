#ckr_utils:guis/track_edit/_spawn_track
# 生成已保存轨道
# 输入storage ckr_utils:io input
# 以iframe player为执行者

# 先缓存输入，旧存档缺少的列表按空列表处理
execute unless data storage ckr_utils:io input{} run return fail
data modify storage ckr_utils:io temp_track set value {plane_plates:[],slope_plates:[],strip_plates:[],wall_plates:[],pool_plates:[],deco_plates:[]}
data modify storage ckr_utils:io temp_track merge from storage ckr_utils:io input

kill @e[tag=ckr_plane]
kill @e[tag=ckr_slope]
kill @e[tag=ckr_plane_display]
kill @e[tag=ckr_slope_display]
function ckr_utils:guis/marker_edit/_clear
execute as @e[tag=ckr_utils_wall_area] run function ckr_utils:wall_area/_delete_display_as
execute as @e[tag=ckr_utils_wall_area] run function ckr_utils:wall_area/_del
execute as @e[tag=ckr_utils_pool_area] run function ckr_utils:pool_area/_delete_display_as
execute as @e[tag=ckr_utils_pool_area] run function ckr_utils:pool_area/_del
execute as @e[tag=ckr_utils_strip_area] run function ckr_utils:strip_area/_del
execute as @e[tag=ckr_utils_strip_area_display] run function math:visual_plane/_del
execute as @e[tag=ckr_deco] run function module_control:_call_method {path:"_delete_display_as"}
execute as @e[tag=ckr_deco] run function module_control:_call_method {path:"_del"}

# 调用平面构造器
scoreboard players set vp_progress int 0
data modify storage ckr_utils:io list_planes set from storage ckr_utils:io temp_track.plane_plates
execute store result score planes_cnt int run data get storage ckr_utils:io list_planes
function ckr_utils:constructors/spawn_planes/_start
function ckr_utils:constructors/spawn_planes/_iter_all

tag @e[tag=vp_instance,tag=!vve_slope_display] add ckr_plane
tag @e[tag=vp_instance,tag=vve_slope_display] add ckr_plane_display
tag @e[tag=vp_instance] remove vp_instance

# 调用斜面构造器
scoreboard players set vp_progress int 0
data modify storage ckr_utils:io list_slopes set from storage ckr_utils:io temp_track.slope_plates
execute store result score slopes_cnt int run data get storage ckr_utils:io list_slopes
function ckr_utils:constructors/spawn_slopes/_start
function ckr_utils:constructors/spawn_slopes/_iter_all

tag @e[tag=vp_instance,tag=!vve_slope_display] add ckr_slope
tag @e[tag=vp_instance,tag=vve_slope_display] add ckr_slope_display
tag @e[tag=vp_instance] remove vp_instance

# 调用条带构造器
scoreboard players set vp_progress int 0
data modify storage ckr_utils:io list_strips set from storage ckr_utils:io temp_track.strip_plates
execute store result score strips_cnt int run data get storage ckr_utils:io list_strips
function ckr_utils:constructors/spawn_strips/_start
function ckr_utils:constructors/spawn_strips/_iter_all
tag @e[tag=vp_instance] remove vp_instance

# 调用墙壁构造器
scoreboard players set vp_progress int 0
data modify storage ckr_utils:io list_walls set from storage ckr_utils:io temp_track.wall_plates
execute store result score walls_cnt int run data get storage ckr_utils:io list_walls
function ckr_utils:constructors/spawn_walls/_start
function ckr_utils:constructors/spawn_walls/_iter_all
tag @e[tag=vp_instance] remove vp_instance

# 调用刷怪区构造器
scoreboard players set vp_progress int 0
data modify storage ckr_utils:io list_pools set from storage ckr_utils:io temp_track.pool_plates
execute store result score pools_cnt int run data get storage ckr_utils:io list_pools
function ckr_utils:constructors/spawn_pools/_start
function ckr_utils:constructors/spawn_pools/_iter_all
tag @e[tag=vp_instance] remove vp_instance

# 调用装饰物构造器
scoreboard players set vp_progress int 0
data modify storage ckr_utils:io list_decos set from storage ckr_utils:io temp_track.deco_plates
execute store result score decos_cnt int run data get storage ckr_utils:io list_decos
function ckr_utils:constructors/spawn_decos/_start
function ckr_utils:constructors/spawn_decos/_iter_all
tag @e[tag=vp_instance] remove vp_instance
function ckr_utils:guis/track_edit/spawn_track/spawn_markers

# 构造器共用 input，恢复完整赛道，供再次载入
data modify storage ckr_utils:io input set from storage ckr_utils:io temp_track

# 在玩家的编辑会话中只保留无法从实例还原的参数
data remove storage ckr_utils:io temp_track.plane_plates
data remove storage ckr_utils:io temp_track.slope_plates
data remove storage ckr_utils:io temp_track.strip_plates
data remove storage ckr_utils:io temp_track.wall_plates
data remove storage ckr_utils:io temp_track.pool_plates
data remove storage ckr_utils:io temp_track.deco_plates
data remove storage ckr_utils:io temp_track.marker_plates
function iframe:player_space/_get
data modify storage iframe:io player.track_config set from storage ckr_utils:io temp_track
data remove storage ckr_utils:io temp_track
execute store result storage iframe:io player.slope_cnt int 1 if entity @e[tag=ckr_slope]
execute store result storage iframe:io player.plane_cnt int 1 if entity @e[tag=ckr_plane]
execute store result storage iframe:io player.deco_cnt int 1 if entity @e[tag=ckr_deco]
execute store result storage iframe:io player.pool_cnt int 1 if entity @e[tag=ckr_utils_pool_area]
execute store result storage iframe:io player.wall_cnt int 1 if entity @e[tag=ckr_utils_wall_area]
function iframe:player_space/_store
