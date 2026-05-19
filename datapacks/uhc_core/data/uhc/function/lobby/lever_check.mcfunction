# ==========================================
# [SUHC] 开局拉杆检测
# ==========================================
# 1. 报错：如果拉杆被拉下，但有人没选队伍 (检测 team=)
execute if block 0 200 0 lever[powered=true] if entity @a[team=] run tellraw @a {"text":"All players must join a team before starting.","color":"red"}
execute if block 0 200 0 lever[powered=true] if entity @a[team=] run setblock 0 200 0 lever[powered=false]

# 2. 成功：全员就绪，触发启动序列 (除非有人没队伍，否则启动)
execute if block 0 200 0 lever[powered=true] unless entity @a[team=] run scoreboard players set Global uhc_state 1
execute if score Global uhc_state matches 1 if block 0 200 0 lever[powered=true] run tellraw @a {"text":"Opening portal...","color":"green","bold":true}
execute if score Global uhc_state matches 1 if block 0 200 0 lever[powered=true] run schedule function uhc:start/seq_1 3s
execute if score Global uhc_state matches 1 if block 0 200 0 lever[powered=true] run setblock 0 200 0 lever[powered=false]