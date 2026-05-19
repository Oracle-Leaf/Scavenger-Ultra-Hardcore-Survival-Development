# A. 强制中毒：给所有生存/冒险模式玩家补上 2 秒中毒 (true 表示隐藏粒子)
# 只要计时器没跑完，每 0.05 秒都会补一次，牛奶完全没用
effect give @a[gamemode=!creative,gamemode=!spectator] minecraft:poison 2 0 true

# B. 计时器减 1
scoreboard players remove #global voodoo_time 1

# C. 持续播放女巫笑声 (每 10 秒播放一次)# C. 持续播放女巫笑声 (每 10 秒播放一次)
scoreboard players operation #temp voodoo_time = #global voodoo_time
scoreboard players operation #temp voodoo_time %= #200_const math
execute if score #temp voodoo_time matches 0 run playsound minecraft:entity.witch.ambient master @a ~ ~ ~ 0.5 0.8

# D. 结束提醒
execute if score #global voodoo_time matches 0 run tellraw @a {"text":"巫毒的迷雾终于消散了...","color":"gray"}