# 在所有存活玩家脚下召唤获胜烟花
execute at @a[gamemode=survival] run summon firework_rocket ~ ~ ~ {LifeTime:15,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"large_ball",colors:[16755200,16711680],fade_colors:[16776960],has_trail:1b,has_twinkle:1b}]}}}}
# 如果游戏依然在结算期(state=3)，每 0.5 秒再放一次
execute if score Global uhc_state matches 3 run schedule function uhc:win/animation/fireworks 10t