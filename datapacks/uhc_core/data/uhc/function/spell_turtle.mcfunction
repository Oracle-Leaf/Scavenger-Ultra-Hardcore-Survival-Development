# ==========================================
# [SUHC] 触发特殊道具：神龟的庇护 (Turtle)
# ==========================================

# 1. 剥夺进度以便下次触发
advancement revoke @s only uhc:consume_turtle

# 2. 建造外部实心黑曜石壳 (2格厚的来源)
# 从脚下往深处挖2格作为地基，向上盖到头顶上方
fill ~-3 ~-2 ~-3 ~3 ~4 ~3 minecraft:obsidian

# 3. 掏空内部空间 (让玩家站在 3x3x3 的空气里)
# 这样墙壁、天花板和地板就正好留下了 2 格的厚度
fill ~-1 ~0 ~-1 ~1 ~2 ~1 minecraft:air

# 4. 播放铁砧放置的沉重撞击声
playsound minecraft:block.anvil.place master @a ~ ~ ~ 1 0.7

# 5. 播报消息
tellraw @a ["",{"text":"\u26e8 ","color":"green"},{"selector":"@s","color":"dark_green"},{"text":" 开启了神龟的庇护！坚不可摧！","color":"gray"}]