#ckr_utils:guis/marker_edit/add_link
# ckr_utils:guis/marker_edit/link、restore/edge调用
# 用有向点对记录连接。铁剑删除点后，构建时丢弃失去端点的边

$execute unless entity @e[tag=ckr_route_link,nbt={data:{a:$(a),b:$(b)}}] run summon marker 0 8 0 {Tags:["ckr_route_link"],data:{a:$(a),b:$(b)}}
