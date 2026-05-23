# ==========================================
# [SUHC] 游戏阶段主循环
# ==========================================
# 0. 游戏中允许存活玩家发起平局投票
scoreboard players enable @a[gamemode=survival] vote_draw

# 1. 实时检测玩家死亡
function uhc:game/death_check

# 2. 性能优化：使用计时器，每 20 ticks (1秒) 执行一次胜利判定，没必要每刻都算
execute if score Global game_timer matches 20.. run function uhc:game/win_check
execute if score Global game_timer matches 20.. run function uhc:game/stack_check
execute if score Global game_timer matches 20.. run scoreboard players set Global game_timer 0
scoreboard players add Global game_timer 1
