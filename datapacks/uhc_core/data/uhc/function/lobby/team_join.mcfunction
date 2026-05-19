# ==========================================
# [SUHC] 队伍分配逻辑
# ==========================================
# 红队
execute as @a[team=!red] at @s if block ~ ~-1 ~ minecraft:red_concrete run team join red @s
execute as @a[team=red] at @s if block ~ ~-1 ~ minecraft:red_concrete run title @s actionbar {"text":"You have joined the red team","color":"red"}

# 黄队
execute as @a[team=!yellow] at @s if block ~ ~-1 ~ minecraft:yellow_concrete run team join yellow @s
execute as @a[team=yellow] at @s if block ~ ~-1 ~ minecraft:yellow_concrete run title @s actionbar {"text":"You have joined the yellow team","color":"gold"}

# 蓝队
execute as @a[team=!blue] at @s if block ~ ~-1 ~ minecraft:blue_concrete run team join blue @s
execute as @a[team=blue] at @s if block ~ ~-1 ~ minecraft:blue_concrete run title @s actionbar {"text":"You have joined the blue team","color":"blue"}

# 绿队
execute as @a[team=!green] at @s if block ~ ~-1 ~ minecraft:green_concrete run team join green @s
execute as @a[team=green] at @s if block ~ ~-1 ~ minecraft:green_concrete run title @s actionbar {"text":"You have joined the green team","color":"green"}

# 退出队伍 (踩白色混凝土)
execute as @a at @s if block ~ ~-1 ~ minecraft:white_concrete run team leave @s
execute as @a[team=] at @s if block ~ ~-1 ~ minecraft:white_concrete run title @s actionbar {"text":"Please select a team","color":"white"}
