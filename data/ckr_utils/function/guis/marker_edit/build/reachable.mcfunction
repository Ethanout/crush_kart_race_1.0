#ckr_utils:guis/marker_edit/build/reachable
# ckr_utils:guis/marker_edit/build/check_point调用
$execute if score #$(id) ckr_route_pre matches 0.. if score #$(id) ckr_route_post matches 0.. run return 1
$execute unless score #$(id) ckr_route_pre matches 0.. run tellraw @a {text:"从起点无法到达 #$(id)，请补上连线。",color:"red"}
$execute unless score #$(id) ckr_route_post matches 0.. run tellraw @a {text:"从 #$(id) 无法回到起点，请检查合流和闭环。",color:"red"}
scoreboard players set temp_invalid int 1
