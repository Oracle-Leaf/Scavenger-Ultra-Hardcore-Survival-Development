# 将状态切入 3 (结算期)
scoreboard players set Global uhc_state 3

# 播放音效与标题
playsound minecraft:entity.ender_dragon.growl master @a
title @a title {"text":"握手言和！","color":"yellow","bold":true}
tellraw @a {"text":"[SUHC] 所有存活玩家同意结束游戏，本局以平局告终。","color":"yellow"}

# 清理投票标签
tag @a remove wants_draw

# 10秒后重置大厅
schedule function uhc:win/reset 10s