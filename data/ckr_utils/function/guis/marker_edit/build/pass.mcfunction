#ckr_utils:guis/marker_edit/build/pass
# ckr_utils:guis/marker_edit/_build调用
# 正边权，至多 V-1 轮。一次扫描中两张距离表都没有更新即可结束

scoreboard players remove temp_passes int 1
execute if score temp_passes int matches ..0 run return 0
scoreboard players set temp_changed int 0
execute as @e[tag=ckr_route_link] run function ckr_utils:guis/marker_edit/build/relax with entity @s data
execute if score temp_changed int matches 1 run function ckr_utils:guis/marker_edit/build/pass
