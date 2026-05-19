# 1. 剥夺进度以便下次触发
advancement revoke @s only uhc:consume_conspiracy

# 2. 核心机制：传送到随机一名生存模式玩家身边
# distance=0.1.. 确保不会选中自己
# sort=random,limit=1 确保在符合条件的人中随机挑选1个
execute at @a[gamemode=survival,distance=0.1..,sort=random,limit=1] run tp @s ~ ~ ~

# 3. 心理战音效
playsound minecraft:block.end_portal.spawn master @a ~ ~ ~ 1 1

# 4. 全屏播报
tellraw @a ["",{"text":"\u2694 ","color":"dark_gray"},{"selector":"@s","color":"gray"},{"text":" 发动了阴谋！他已潜伏至某人身边...","color":"dark_gray"}]