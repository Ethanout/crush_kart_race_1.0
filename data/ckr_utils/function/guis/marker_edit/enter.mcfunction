#ckr_utils:guis/marker_edit/enter
# iframe 进入路线编辑器

function iframe:player_space/_get
execute unless data storage iframe:io player.cache_inv run function iframe:_inv
function ckr_utils:guis/marker_edit/items
tellraw @s [{"text":"路线编辑  ","color":"aqua"},"连续放点自动连线。第 2 格选择分叉点，第 4 格接到已有点或回到起点。"]
tellraw @s "靠近目标点右键使用工具。第 6 格构建，第 7 格还原，第 9 格返回。"
