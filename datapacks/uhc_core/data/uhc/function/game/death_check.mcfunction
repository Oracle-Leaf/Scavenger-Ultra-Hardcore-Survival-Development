# ==========================================
# [SUHC] 死亡与淘汰逻辑
# ==========================================
# 当有玩家死亡时 (deaths 分数 >= 1)
# 1. 强制转为旁观者模式
execute as @a[scores={deaths=1..}] run gamemode spectator @s

# 2. 播放全服打雷音效 (极具压迫感)
execute as @a[scores={deaths=1..}] run playsound minecraft:entity.lightning_bolt.thunder ambient @a

# 3. 全服播报淘汰信息
execute as @a[scores={deaths=1..}] run tellraw @a ["",{"selector":"@s","color":"red","bold":true},{"text":" 陨落了！","color":"gray"}]

# 4. 重置该玩家的死亡分数，防止重复触发
execute as @a[scores={deaths=1..}] run scoreboard players set @s deaths 0