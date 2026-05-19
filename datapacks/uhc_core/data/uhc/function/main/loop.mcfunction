# ==========================================
# [SUHC] 主循环与坐标运算模块 (灵感来源: Bingo hud)
# ==========================================

# ------------------------------------------
# A. 状态机路由 (State Machine Router)
# 根据不同的 uhc_state，将任务分发给不同的模块处理
# ------------------------------------------
execute if score Global uhc_state matches 0 run function uhc:lobby/main
execute if score Global uhc_state matches 2 run function uhc:game/main

# 防漏洞机制：如果游戏已经开始，此时有无队伍的新玩家进入，强制变成旁观者
execute if score Global uhc_state matches 2 as @a[team=] run gamemode spectator @s


# ------------------------------------------
# B. 相对坐标雷达计算 (核心逻辑)
# ------------------------------------------
# 步骤 1：获取每个玩家真实的绝对坐标 (存入 x_pos 和 z_pos)
execute as @a run execute store result score @s x_pos run data get entity @s Pos[0]
execute as @a run execute store result score @s z_pos run data get entity @s Pos[2]

# 步骤 2：复制绝对坐标到相对坐标计分板，准备做减法
execute as @a run scoreboard players operation @s x_rel = @s x_pos
execute as @a run scoreboard players operation @s z_rel = @s z_pos

# 步骤 3：进行减法运算 (真实坐标 - 一百万中心点 = 相对坐标)
execute as @a run scoreboard players operation @s x_rel -= #center_x x_pos
execute as @a run scoreboard players operation @s z_rel -= #center_z z_pos

# ------------------------------------------
# C. 虚拟坐标系计算 (核心逻辑)
# ------------------------------------------

# 1. 获取玩家当前在 Minecraft 世界中的“真实绝对坐标”
# 使用 store result 将玩家的 Pos[0] (X) 和 Pos[2] (Z) 存入计分板
execute as @a run execute store result score @s x_rel run data get entity @s Pos[0]
execute as @a run execute store result score @s z_rel run data get entity @s Pos[2]

# 2. 坐标平移：虚拟坐标 = 真实坐标 - 随机中心点坐标
# 这样一来，本次游戏的随机中心点位置在计分板里就会变成 0
execute as @a run scoreboard players operation @s x_rel -= #center_x x_pos
execute as @a run scoreboard players operation @s z_rel -= #center_z z_pos

# ------------------------------------------
# D. UI 更新与显示
# ------------------------------------------
# 将算好的虚拟坐标显示在所有非旁观者玩家的 Actionbar 上
execute as @a[gamemode=!spectator] run title @s actionbar ["",{"text":"[SUHC] ","color":"gold","bold":true},{"text":"战场坐标: ","color":"gray"},{"text":"X: ","color":"aqua"},{"score":{"name":"@s","objective":"x_rel"},"color":"white"},{"text":"   Z: ","color":"aqua"},{"score":{"name":"@s","objective":"z_rel"},"color":"white"}]

# ==========================================
# E. 附魔台投掷合成检测
# ==========================================
# 寻找带有自定义数据的掉落物书本，并检测其下方或当前位置是否是附魔台
execute as @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{uhc_enchant:{}}}}}] at @s if block ~ ~-0.5 ~ minecraft:enchanting_table run function uhc:enchant_detect
execute as @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{uhc_enchant:{}}}}}] at @s if block ~ ~ ~ minecraft:enchanting_table run function uhc:enchant_detect

# ==========================================
# 巫毒逻辑每 Tick 检查
# ==========================================

# 1. 检查计时器是否大于 0
execute if score #global voodoo_time matches 1.. run function uhc:voodoo_tick

# ==========================================
# 诅咒逻辑每 Tick 检查
# ==========================================

# 如果诅咒计时器大于 0，执行每一刻的逻辑
execute if score #global curse_time matches 1.. run function uhc:curse_tick

# ==========================================
# 冰刺融化检测 (精确检测药水云寿命)
# ==========================================
execute as @e[type=area_effect_cloud,tag=ice_trap] if data entity @s {Age:39} at @s run fill ~-1 ~0 ~-1 ~1 ~2 ~1 minecraft:air replace minecraft:ice
