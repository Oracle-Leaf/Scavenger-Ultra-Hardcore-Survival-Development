# 1. 剥夺进度以便下次触发
advancement revoke @s only uhc:consume_curse

# 2. 设置倒计时：2 分钟 = 120 秒 = 2400 Tick
# 存给虚拟对象 #global
scoreboard players set #global curse_time 2400

# 3. 初始音效与提示
# 播放凋零诞生的恐怖声音，音调调低 (0.5) 增加压迫感
playsound minecraft:entity.wither.spawn master @a ~ ~ ~ 1 0.5
tellraw @a ["",{"text":"\u2620 ","color":"dark_purple"},{"selector":"@s","color":"dark_purple"},{"text":" 释放了古老的诅咒！全场玩家生命正在枯萎！","color":"red"}]