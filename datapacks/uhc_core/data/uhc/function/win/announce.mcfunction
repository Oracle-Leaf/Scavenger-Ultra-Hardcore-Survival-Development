# ==========================================
# [SUHC] 胜利宣判与过场动画
# ==========================================
# 1. 将状态切入 3 (结算期)，停止 game/main 的循环
scoreboard players set Global uhc_state 3

# 2. 播放末影龙死亡音效 (来自 Bingo)
playsound minecraft:entity.ender_dragon.death master @a

# 3. 判定最终获胜队伍并展示全屏大字
execute if score #red alive_count matches 1.. run title @a title {"text":"红队 获得了最终胜利！","color":"red","bold":true}
execute if score #yellow alive_count matches 1.. run title @a title {"text":"黄队 获得了最终胜利！","color":"yellow","bold":true}
execute if score #blue alive_count matches 1.. run title @a title {"text":"蓝队 获得了最终胜利！","color":"blue","bold":true}
execute if score #green alive_count matches 1.. run title @a title {"text":"绿队 获得了最终胜利！","color":"green","bold":true}

# 罕见情况：同归于尽
execute if score #teams_alive alive_count matches 0 run title @a title {"text":"同归于尽，无人幸存！","color":"gray","bold":true}

# 4. 开始燃放烟花
function uhc:win/animation/fireworks

# 5. 倒数 10 秒后，执行终极重置
tellraw @a {"text":"[SUHC] 比赛结束！系统将在 10 秒后重置地图并返回大厅。","color":"aqua"}
schedule function uhc:win/reset 10s