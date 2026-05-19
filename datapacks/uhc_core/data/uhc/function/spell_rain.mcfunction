# 1. 剥夺进度
advancement revoke @s only uhc:consume_rain

# 2. 核心：改变天气为雷暴 (持续 10 分钟，足够三叉戟玩家收割了)
weather thunder 12000

# 3. 氛围音效：震撼全场的雷声
playsound minecraft:entity.lightning_bolt.thunder master @a ~ ~ ~ 1 0.8

# 4. 全屏播报
tellraw @a ["",{"text":"\u26c8 ","color":"blue"},{"selector":"@s","color":"aqua"},{"text":" 祭出了求雨！天空瞬间被雷暴吞噬！","color":"dark_aqua"}]

# 5. 视觉效果：在使用者头顶释放一些雨滴粒子
particle minecraft:rain ~ ~3 ~ 2 1 2 0.1 100