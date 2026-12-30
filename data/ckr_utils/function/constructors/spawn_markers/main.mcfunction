#ckr_utils:constructors/spawn_markers/main
# ckr_game:_build_async_main 通过 module_control:_call_method 调用
# 每次加载一段。全部完成或中途失败时，vp_progress 都会变成 100，随后删除构造器

function ckr_utils:constructors/spawn_markers/_get
execute if score vp_progress int matches 0 run function ckr_utils:constructors/spawn_markers/_start
function ckr_utils:constructors/spawn_markers/_iter
function ckr_utils:constructors/spawn_markers/_store
execute if score vp_progress int matches 100 run function ckr_utils:constructors/spawn_markers/_del
