# ==========================================
# [SUHC] 执行附魔覆盖 (宏)
# 当前执行者：附魔书实体，变量传入：$(id) 和 $(lvl)
# ==========================================

# 1. 读取目标装备上现有的这个附魔等级 (如果没有则默认为 0)
$execute store result score @s current_lvl run data get entity @e[type=item,tag=valid_target,limit=1] Item.components."minecraft:enchantments".levels."$(id)"

# 2. 【关键修复】将附魔书传入的等级，赋值给另一个计分板 (宏会将 $(lvl) 替换为数字，如 2)
$scoreboard players set @s book_lvl $(lvl)

# 3. 安全锁：让两个计分板对比。只有 书本分数 > 装备分数 时，才执行附魔！
$execute if score @s book_lvl > @s current_lvl run data modify entity @e[type=item,tag=valid_target,limit=1] Item.components."minecraft:enchantments".levels."$(id)" set value $(lvl)

# 4. 如果融合成功，播放铁砧敲击声、炫酷特效，并销毁书本
execute if score @s book_lvl > @s current_lvl run playsound minecraft:block.anvil.use master @a ~ ~ ~ 1 1.2
execute if score @s book_lvl > @s current_lvl run particle minecraft:enchant ~ ~ ~ 0.5 0.5 0.5 0.1 50
execute if score @s book_lvl > @s current_lvl run kill @s