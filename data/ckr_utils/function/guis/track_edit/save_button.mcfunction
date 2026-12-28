#ckr_utils:guis/track_edit/save_button
# ckr_utils:guis/track_edit/main调用

function iframe:player_space/_get
data modify storage ckr_utils:io temp set value {slope_plates:[],plane_plates:[],strip_plates:[],wall_plates:[],pool_plates:[],deco_plates:[]}
execute if data storage iframe:io player.track_config run data modify storage ckr_utils:io temp merge from storage iframe:io player.track_config

# 旧版编辑器可能只给展示实体编号，补齐缺失分数以便按序保存
scoreboard players add @e[tag=ckr_plane] int 0
scoreboard players add @e[tag=ckr_slope] int 0
scoreboard players add @e[tag=ckr_deco] int 0

execute if entity @e[tag=ckr_slope,tag=!tmp,limit=1] run function ckr_utils:guis/track_edit/append_slope
execute if entity @e[tag=ckr_plane,tag=!tmp,limit=1] run function ckr_utils:guis/track_edit/append_plane
execute if entity @e[tag=ckr_utils_strip_area,tag=!tmp,limit=1] run function ckr_utils:guis/track_edit/append_strip
execute if entity @e[tag=ckr_utils_wall_area,tag=!tmp,limit=1] run function ckr_utils:guis/track_edit/append_wall
execute if entity @e[tag=ckr_utils_pool_area,tag=!tmp,limit=1] run function ckr_utils:guis/track_edit/append_pool
execute if entity @e[tag=ckr_deco,tag=!tmp,limit=1] run function ckr_utils:guis/track_edit/append_deco
tag @e[tag=tmp] remove tmp

execute at @s run setblock ~ ~ ~ chest{Items:[{id:"minecraft:glass",count:1,Slot:0b,components:{"minecraft:custom_data":{track_data:{}}}}]}
execute at @s run data modify block ~ ~ ~ Items[0].components."minecraft:custom_data".track_data set from storage ckr_utils:io temp
