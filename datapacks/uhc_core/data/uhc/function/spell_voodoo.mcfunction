# 1. 剥夺进度以便下次触发
advancement revoke @s only uhc:consume_voodoo

# 2. 设置倒计时：30分钟 = 1800秒 = 36000 Tick
# 我们把这个分数存给一个虚拟对象 #global
scoreboard players set #global voodoo_time 36000

# 3. 初始音效与提示
playsound minecraft:entity.witch.celebrate master @a ~ ~ ~ 1 0.8
tellraw @a ["",{"text":"\u2620 ","color":"dark_green"},{"selector":"@s","color":"green"},{"text":" 释放了巫毒！全场陷入30分钟的剧毒折磨！","color":"red"}]