#ckr_vehicles:respawn_player_pos
# ckr_vehicles:_respawn调用

# 玩家返回检查点
data modify entity @s Pos set from storage math:io xyz
execute at @s as @a[tag=vp_gamer] if score @s ckr_vehicle_slot = tempid int run tp @s ~ ~ ~