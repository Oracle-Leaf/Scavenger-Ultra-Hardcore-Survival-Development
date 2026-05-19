# ==========================================
# [SUHC] 大厅主循环
# ==========================================
# 给予大厅玩家增益效果，防止饥饿和视野受限
effect give @a[gamemode=adventure] minecraft:saturation 10 0 true
effect give @a[gamemode=adventure] minecraft:night_vision 11 0 true
effect give @a[gamemode=adventure] minecraft:weakness 1 4 true

# 锁定和平难度与冒险模式
difficulty peaceful
gamemode adventure @a[gamemode=!spectator,gamemode=!creative]

# 持续调用入队逻辑与拉杆检测
function uhc:lobby/team_join
function uhc:lobby/lever_check