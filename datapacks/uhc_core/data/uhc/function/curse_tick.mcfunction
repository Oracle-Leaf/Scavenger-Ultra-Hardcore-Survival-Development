# A. 强制凋零：给所有生存/冒险模式玩家补上 2 秒凋零效果
effect give @a[gamemode=!creative,gamemode=!spectator] minecraft:wither 2 0 true

# B. 计时器减 1
scoreboard players remove #global curse_time 1

# C. 氛围渲染：每 5 秒在所有玩家身边产生一些紫色的烟雾粒子
# (1) 将当前剩余时间复制给临时对象 #temp
scoreboard players operation #temp curse_time = #global curse_time
# (2) 对临时对象求余数 (除以 100)
scoreboard players operation #temp curse_time %= #100_const math
# (3) 判断余数是否为 0，如果是，则执行粒子效果
execute if score #temp curse_time matches 0 at @a run particle minecraft:witch ~ ~1 ~ 0.5 0.5 0.5 0.01 10

# D. 结束提醒
execute if score #global curse_time matches 0 run tellraw @a {"text":"死亡诅咒的阴影退散了...","color":"light_purple"}