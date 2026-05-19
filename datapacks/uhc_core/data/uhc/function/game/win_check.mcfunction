# ==========================================
# [SUHC] 存活队伍扫描器
# ==========================================
# 1. 重置各队的虚拟存活计数器
scoreboard players set #red alive_count 0
scoreboard players set #yellow alive_count 0
scoreboard players set #blue alive_count 0
scoreboard players set #green alive_count 0

# 2. 遍历所有生存模式的玩家，按队伍累加人数
execute as @a[team=red,gamemode=survival] run scoreboard players add #red alive_count 1
execute as @a[team=yellow,gamemode=survival] run scoreboard players add #yellow alive_count 1
execute as @a[team=blue,gamemode=survival] run scoreboard players add #blue alive_count 1
execute as @a[team=green,gamemode=survival] run scoreboard players add #green alive_count 1

# 3. 统计当前还有几个队伍存活
scoreboard players set #teams_alive alive_count 0
execute if score #red alive_count matches 1.. run scoreboard players add #teams_alive alive_count 1
execute if score #yellow alive_count matches 1.. run scoreboard players add #teams_alive alive_count 1
execute if score #blue alive_count matches 1.. run scoreboard players add #teams_alive alive_count 1
execute if score #green alive_count matches 1.. run scoreboard players add #teams_alive alive_count 1

# 4. 终局判定：如果存活队伍数 <= 1，直接触发胜利清算！
execute if score #teams_alive alive_count matches ..1 run function uhc:win/announce