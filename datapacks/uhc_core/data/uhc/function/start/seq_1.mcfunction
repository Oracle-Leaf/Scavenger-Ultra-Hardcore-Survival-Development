# ==========================================
# [SUHC] 启动序列 1：小黑屋与随机探路者选址
# ==========================================
# 1. 关入小黑屋 (黑盒子)
setblock 0 249 0 barrier
tp @a 0 250 0
effect give @a minecraft:blindness 10 1 true
# 给玩家 12 秒的无敌抗性，彻底杜绝意外死亡
effect give @a minecraft:resistance 12 255 true
title @a title {"text":"正在锁定随机安全坐标...","color":"gold"}
playsound minecraft:block.beacon.activate ambient @a

# 2. 在世界原点召唤四个隐形无敌的盔甲架 (探路者)
summon armor_stand 0 100 0 {Tags:["pathfinder","red_spawn"],Marker:1b,Invisible:1b}
summon armor_stand 0 100 0 {Tags:["pathfinder","yellow_spawn"],Marker:1b,Invisible:1b}
summon armor_stand 0 100 0 {Tags:["pathfinder","blue_spawn"],Marker:1b,Invisible:1b}
summon armor_stand 0 100 0 {Tags:["pathfinder","green_spawn"],Marker:1b,Invisible:1b}

# 3. 核心机制：随机生成本次游戏的中心点坐标 (例如在 -200万 到 200万 之间)
execute store result score #center_x x_pos run random value -2000000..2000000
execute store result score #center_z z_pos run random value -2000000..2000000

# 4. 将计分板里的随机坐标存入 NBT 存储中，准备喂给宏指令 (Macro)
execute store result storage uhc:run center.x int 1 run scoreboard players get #center_x x_pos
execute store result storage uhc:run center.z int 1 run scoreboard players get #center_z z_pos

# 5. 调用宏函数，将探路者以该随机坐标为中心打散
function uhc:start/spread_macro with storage uhc:run center

# 6. 强制加载探路者所在的随机区块
execute as @e[tag=pathfinder] at @s run forceload add ~ ~

# 7. 安排 10 秒后执行 seq_2
tellraw @a {"text":"[系统] 正在为您生成遥远的随机战场区块，请稍候...","color":"gray","italic":true}
schedule function uhc:start/seq_2 10s