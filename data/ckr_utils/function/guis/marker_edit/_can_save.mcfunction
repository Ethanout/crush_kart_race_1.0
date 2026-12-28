#ckr_utils:guis/marker_edit/_can_save
# 保存或还原前检查，避免半成品或尚未加载的区块覆盖原路线

execute if entity @e[tag=ckr_route_new] run return fail
execute if entity @e[tag=ckr_route_point] run tellraw @s "还有路线点未构建，请回到路线编辑器使用第 6 格。"
execute if entity @e[tag=ckr_route_point] run return fail
execute store result score stemp_found int if entity @e[tag=ckr_utils_track_marker,tag=!vp_instance]
execute if score #expected ckr_route_id matches 1.. unless score stemp_found int = #expected ckr_route_id run tellraw @s "路线尚未全部加载，请等待区块加载或检查出错的模板后重载。"
execute if score #expected ckr_route_id matches 1.. unless score stemp_found int = #expected ckr_route_id run return fail
return 1
