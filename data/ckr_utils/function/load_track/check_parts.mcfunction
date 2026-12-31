#ckr_utils:load_track/check_parts
# ckr_utils:load_track/read调用
# 每类模板都要有构造器需要的坐标和尺寸。缺少字段时，匹配到的数量会少于模板总数

execute unless data storage ckr_utils:io temp_preview{plane_plates:[]} unless data storage ckr_utils:io temp_preview.plane_plates[0] run return fail
execute store result score temp_size int if data storage ckr_utils:io temp_preview.plane_plates[]
execute store result score temp_found int if data storage ckr_utils:io temp_preview.plane_plates[].range[3]
execute unless score temp_found int = temp_size int run return fail
execute store result score temp_found int if data storage ckr_utils:io temp_preview.plane_plates[].y
execute unless score temp_found int = temp_size int run return fail

execute unless data storage ckr_utils:io temp_preview{slope_plates:[]} unless data storage ckr_utils:io temp_preview.slope_plates[0] run return fail
execute store result score temp_size int if data storage ckr_utils:io temp_preview.slope_plates[]
execute store result score temp_found int if data storage ckr_utils:io temp_preview.slope_plates[].coord[2]
execute unless score temp_found int = temp_size int run return fail
execute store result score temp_found int if data storage ckr_utils:io temp_preview.slope_plates[].size[2]
execute unless score temp_found int = temp_size int run return fail

execute unless data storage ckr_utils:io temp_preview{wall_plates:[]} unless data storage ckr_utils:io temp_preview.wall_plates[0] run return fail
execute store result score temp_size int if data storage ckr_utils:io temp_preview.wall_plates[]
execute store result score temp_found int if data storage ckr_utils:io temp_preview.wall_plates[].center[2]
execute unless score temp_found int = temp_size int run return fail
execute store result score temp_found int if data storage ckr_utils:io temp_preview.wall_plates[].size[2]
execute unless score temp_found int = temp_size int run return fail
execute store result score temp_found int if data storage ckr_utils:io temp_preview.wall_plates[].nvec[2]
execute unless score temp_found int = temp_size int run return fail

execute unless data storage ckr_utils:io temp_preview{pool_plates:[]} unless data storage ckr_utils:io temp_preview.pool_plates[0] run return fail
execute store result score temp_size int if data storage ckr_utils:io temp_preview.pool_plates[]
execute store result score temp_found int if data storage ckr_utils:io temp_preview.pool_plates[].center[2]
execute unless score temp_found int = temp_size int run return fail
execute store result score temp_found int if data storage ckr_utils:io temp_preview.pool_plates[].size[1]
execute unless score temp_found int = temp_size int run return fail

execute unless data storage ckr_utils:io temp_preview{strip_plates:[]} unless data storage ckr_utils:io temp_preview.strip_plates[0] run return fail
execute store result score temp_size int if data storage ckr_utils:io temp_preview.strip_plates[]
execute store result score temp_found int if data storage ckr_utils:io temp_preview.strip_plates[].coord[2]
execute unless score temp_found int = temp_size int run return fail
execute store result score temp_found int if data storage ckr_utils:io temp_preview.strip_plates[].size[2]
execute unless score temp_found int = temp_size int run return fail

execute unless data storage ckr_utils:io temp_preview{deco_plates:[]} unless data storage ckr_utils:io temp_preview.deco_plates[0] run return fail
execute store result score temp_size int if data storage ckr_utils:io temp_preview.deco_plates[]
execute store result score temp_found int if data storage ckr_utils:io temp_preview.deco_plates[].coord[2]
execute unless score temp_found int = temp_size int run return fail

# 斜面和装饰构造器会按 module_prefix 调用函数，只接受项目已有的模块
data remove storage ckr_utils:io temp_preview.slope_plates[{module_prefix:"vve:slope_xp/"}]
data remove storage ckr_utils:io temp_preview.slope_plates[{module_prefix:"vve:slope_xn/"}]
data remove storage ckr_utils:io temp_preview.slope_plates[{module_prefix:"vve:slope_zp/"}]
data remove storage ckr_utils:io temp_preview.slope_plates[{module_prefix:"vve:slope_zn/"}]
execute if data storage ckr_utils:io temp_preview.slope_plates[0] run return fail
data remove storage ckr_utils:io temp_preview.deco_plates[{module_prefix:"ckr_decos:tree_1/"}]
data remove storage ckr_utils:io temp_preview.deco_plates[{module_prefix:"ckr_decos:torch/"}]
data remove storage ckr_utils:io temp_preview.deco_plates[{module_prefix:"ckr_decos:tunnel/"}]
execute if data storage ckr_utils:io temp_preview.deco_plates[0] run return fail

execute if data storage ckr_utils:io temp_preview.marker_plates[0] run return run function ckr_utils:load_track/check_markers
execute unless data storage ckr_utils:io temp_preview{marker_plates:[]} run return fail
return 1
