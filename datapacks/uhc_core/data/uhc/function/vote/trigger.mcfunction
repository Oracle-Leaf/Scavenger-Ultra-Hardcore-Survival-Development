# ==========================================
# [SUHC] 平局投票处理逻辑
# ==========================================
# 1. 玩家分数清零，防止重复执行
scoreboard players set @s vote_draw 0

# 2. 只有在游戏阶段 (state=2) 才能投票
execute if score Global uhc_state matches 2 run tag @s add wants_draw
execute if score Global uhc_state matches 2 run tellraw @a ["",{"selector":"@s","color":"yellow"},{"text":" 发起了平局结束投票！输入 /trigger vote_draw 同意。","color":"gray"}]

# 3. 统计同意平局的存活玩家人数
scoreboard players set #votes alive_count 0
execute as @a[gamemode=survival,tag=wants_draw] run scoreboard players add #votes alive_count 1

# 4. 统计当前所有的存活玩家人数
scoreboard players set #total_alive alive_count 0
execute as @a[gamemode=survival] run scoreboard players add #total_alive alive_count 1

# 5. 如果同意人数 >= 存活总人数，触发平局结算
execute if score Global uhc_state matches 2 if score #total_alive alive_count matches 1.. if score #votes alive_count >= #total_alive alive_count run function uhc:vote/draw_win
