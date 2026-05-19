# 1. 剥夺进度以便下次触发
advancement revoke @s only uhc:consume_ascension

# 2. 核心效果：给予 10 格内所有生存/冒险模式玩家 5 秒漂浮效果
# 参数说明：5 是秒数，4 是等级（等级 5 的漂浮速度相当快，5秒足够升空 20 格以上），true 隐藏粒子
effect give @a[distance=..10,gamemode=survival] minecraft:levitation 5 4 true
effect give @a[distance=..10,gamemode=adventure] minecraft:levitation 5 4 true

# 3. 视觉与听觉冲击
# 播放 1.21 新加入的旋风人风爆音效，极具爆发力
playsound minecraft:entity.breeze.wind_burst master @a ~ ~ ~ 1 1
# 在使用者周围生成大量的风暴粒子（模拟狂风拔地而起）
particle minecraft:poof ~ ~1 ~ 5 2 5 0 50

# 4. 播报消息
tellraw @a ["",{"text":"\u26a1 ","color":"white"},{"selector":"@s","color":"gray"},{"text":" 释放了升腾！狂风将周围的玩家卷入高空！","color":"white"}]