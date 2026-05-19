# 1. 剥夺进度以便下次触发
advancement revoke @s only uhc:consume_ice

# 2. 索敌机制：给距离 0.1~10 格（排除自己）最近的一名生存模式玩家打上受害者标签
tag @p[gamemode=survival,distance=0.1..10] add ice_victim

# 3. 防止窒息伤害：给受害者 2 秒的抗性提升 5 (等级255)，免疫物理和窒息伤害
execute as @a[tag=ice_victim] run effect give @s minecraft:resistance 2 255 true

# 4. 召唤“融化锚点”：在受害者脚下召唤一个存在时间为 40 Tick (2秒) 的隐形药水云
execute at @a[tag=ice_victim] run summon area_effect_cloud ~ ~ ~ {Duration:40,Tags:["ice_trap"],Radius:0f}

# 5. 生成冰刺：将受害者周围 3x3x3 空间替换为冰块
execute at @a[tag=ice_victim] run fill ~-1 ~0 ~-1 ~1 ~2 ~1 minecraft:ice

# 6. 音效与视觉反馈
execute at @a[tag=ice_victim] run playsound minecraft:entity.player.hurt_freeze master @a ~ ~ ~ 1 1
execute at @a[tag=ice_victim] run playsound minecraft:block.glass.break master @a ~ ~ ~ 1 0.5
execute at @a[tag=ice_victim] run particle minecraft:snowflake ~ ~1 ~ 1 1 1 0.05 50

# 7. 播报消息
tellraw @a ["",{"text":"\u2744 ","color":"aqua"},{"selector":"@s","color":"dark_aqua"},{"text":" 释放了冰刺！附近的一名敌人被极寒冻结！","color":"aqua"}]

# 8. 收尾：清除受害者的临时标签，以免干扰下一次释放
tag @a remove ice_victim