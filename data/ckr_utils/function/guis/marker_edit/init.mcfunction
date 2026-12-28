#ckr_utils:guis/marker_edit/init
# 初始化路线编辑器，节点编号和两次最短路的距离表由编辑器独占

scoreboard objectives add ckr_route_id dummy
scoreboard objectives add ckr_route_pre dummy
scoreboard objectives add ckr_route_post dummy
execute unless data storage ckr_utils:io route_chunks run data modify storage ckr_utils:io route_chunks set value []
