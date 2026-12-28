#ckr_utils:guis/marker_edit/remove_link
# ckr_utils:guis/marker_edit/disconnect调用
$execute store success score temp_cut int run kill @e[tag=ckr_route_link,nbt={data:{a:$(a),b:$(b)}}]
$execute if score temp_cut int matches 1 run tellraw @s "已断开 #$(a) → #$(b)。"
$execute unless score temp_cut int matches 1 run tellraw @s "找不到 #$(a) → #$(b) 的连线。"
