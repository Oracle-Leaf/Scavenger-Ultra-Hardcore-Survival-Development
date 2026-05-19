# ==========================================
# [SUHC] 启动序列 2：高空跳伞与发包
# ==========================================
# 0. 清理上一局残留的玩家状态，避免刚开局就被旧 deathCount / 投票标签淘汰或结算
scoreboard players set @a deaths 0
scoreboard players set Global game_timer 0
tag @a remove wants_draw

# 1. 切换为主游戏状态
scoreboard players set Global uhc_state 2
# 只有加入队伍的玩家才能变成生存模式参与大逃杀
gamemode survival @a[team=red]
gamemode survival @a[team=yellow]
gamemode survival @a[team=blue]
gamemode survival @a[team=green]
# 没加队伍的闲散人员直接强制观战
gamemode spectator @a[team=]
difficulty normal
time set day
weather clear

# 2. 将各队玩家传送到对应的探路者高空 150 格处
execute as @a[team=red] at @e[tag=red_spawn,limit=1] run tp @s ~ ~150 ~
execute as @a[team=yellow] at @e[tag=yellow_spawn,limit=1] run tp @s ~ ~150 ~
execute as @a[team=blue] at @e[tag=blue_spawn,limit=1] run tp @s ~ ~150 ~
execute as @a[team=green] at @e[tag=green_spawn,limit=1] run tp @s ~ ~150 ~

# 3. 营造跳伞感与无敌保护
effect clear @a
effect give @a slow_falling 30 0 true
effect give @a resistance 30 4 true
playsound minecraft:item.elytra.flying ambient @a ~ ~ ~ 1 1.5

# 4. 发放初始物资 (适配 1.21.11 最新 NBT 格式)
clear @a
# 4. 发放初始物资 (1.21.11 组件语法)
clear @a
give @a stone_sword 1
give @a stone_pickaxe[minecraft:enchantments={'minecraft:efficiency':2}] 1
give @a stone_axe[minecraft:enchantments={'minecraft:efficiency':2}] 1
give @a stone_shovel[minecraft:enchantments={'minecraft:efficiency':2}] 1
# ==========================================
# [SUHC] 开局发放团队潜影盒逻辑
# ==========================================

#为红色团队发放 10 个红色潜影盒
execute as @a[team=red] run give @s minecraft:red_shulker_box 10

#为蓝色团队发放 10 个蓝色潜影盒
execute as @a[team=blue] run give @s minecraft:blue_shulker_box 10

#为绿色团队发放 10 个绿色潜影盒
execute as @a[team=green] run give @s minecraft:green_shulker_box 10

#为黄色团队发放 10 个黄色潜影盒
execute as @a[team=yellow] run give @s minecraft:yellow_shulker_box 10

# 5. 卸载探路者区块并销毁实体，释放服务器性能
execute as @e[tag=pathfinder] at @s run forceload remove ~ ~
kill @e[tag=pathfinder]

# 6. 宣告开始
title @a title {"text":"Let's Rock！","color":"white","bold":true}
tellraw @a {"text":"Find other scavenger and OFF THEIR HEADS!","color":"gold"}
