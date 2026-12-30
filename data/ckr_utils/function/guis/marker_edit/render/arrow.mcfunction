#ckr_utils:guis/marker_edit/render/arrow
# ckr_utils:guis/marker_edit/render/draw调用
# 执行者为世界实体，执行位置在箭尾，朝向与行驶方向一致

# 从原点沿行驶方向偏移 4 格，得到 math:vec 所需的箭头向量
execute positioned 0.0 0.0 0.0 run tp @s ^ ^ ^4
execute store result score vec_x int run data get entity @s Pos[0] 10000
execute store result score vec_y int run data get entity @s Pos[1] 10000
execute store result score vec_z int run data get entity @s Pos[2] 10000
scoreboard players set vec_n int 15

# 箭头和白线的高度偏移要一致
execute positioned ~ ~0.58 ~ run function math:vec/_render_debug
