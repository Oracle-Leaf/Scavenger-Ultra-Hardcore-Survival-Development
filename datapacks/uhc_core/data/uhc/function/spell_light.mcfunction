# ==========================================
# [SUHC] 触发特殊道具：圣光 (Light)
# 执行者：吃下道具的玩家 (@s)
# ==========================================

# 1. 核心操作：立刻剥夺刚才触发的进度！
# (如果不剥夺，玩家下次再吃圣光就不会触发了)
advancement revoke @s only uhc:consume_light

# 2. 赋予效果：给予全世界所有玩家发光效果，持续 120 秒 (2分钟)
# (参数说明：120是秒数，0是等级，true是隐藏右上角的烦人粒子)
effect give @a minecraft:glowing 120 0 true

# 3. 播放音效：在所有玩家耳边播放信标激活的空灵音效
playsound minecraft:block.beacon.activate master @a ~ ~ ~ 1 1

# 4. 可选：给聊天框发个霸气的全局提示
tellraw @a ["",{"text":"\u26a0 ","color":"gold"},{"selector":"@s","color":"yellow"},{"text":" Behold the Light!","color":"red"}]