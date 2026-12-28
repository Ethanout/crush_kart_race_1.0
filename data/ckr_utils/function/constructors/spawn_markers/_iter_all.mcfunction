#ckr_utils:constructors/spawn_markers/_iter_all
# 构造迭代直到进度为100%
# 输出entity @e[tag=vp_instance]，编辑器在 _start 后设置 stemp_editing 为 1

function ckr_utils:constructors/spawn_markers/_iter
execute unless score vp_progress int matches 100.. run function ckr_utils:constructors/spawn_markers/_iter_all
