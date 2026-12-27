#ckr_hall:main
# 大厅主程序

# 调用父类主程序
function vp_core:hall/main

# 子类主程序
execute if entity @a[tag=vp_joiner] run function vp_core:utils/game_select_ui/main