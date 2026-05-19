# ==========================================
# [SUHC] 世界终极硬重置 (灵感来源: Bingo to_lobby)
# ==========================================
# 1. 停止所有正在计划中的时间调度
schedule clear uhc:start/seq_1
schedule clear uhc:start/seq_2
schedule clear uhc:win/animation/fireworks
schedule clear uhc:win/reset

# 2. 剥夺所有物资、经验、药水，并撤销一切原版进度成就！
clear @a
xp set @a 0 levels
effect clear @a
advancement revoke @a everything

# 3. 暴力重建所有队伍 (彻底清除玩家队伍缓存)
team remove red
team remove yellow
team remove blue
team remove green
function uhc:main/init_teams

# 4. 复位物理大厅环境
setblock 0 200 5 lever[powered=false]

# 5. 将玩家送回大厅，回归初始状态
tp @a 0 200 0
gamemode adventure @a
scoreboard players set Global uhc_state 0

tellraw @a {"text":"[SUHC] 地图状态已安全清理完毕。您可以重新选择队伍开始新的一局！","color":"green"}