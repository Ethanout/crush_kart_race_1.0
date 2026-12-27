#ckr_hall:kill_instance
# ckr_hall:_del调用

execute unless score @s module_id matches 0.. run return run kill @s
function module_control:_call_method {path:"_del"}