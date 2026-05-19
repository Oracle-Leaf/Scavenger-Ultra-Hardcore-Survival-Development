# ==========================================
# [SUHC] 寻找目标装备并准备融合
# ==========================================
# 1. 给触发这本附魔书打个标签 (自己)
tag @s add the_book

# 2. 寻找半径 1 格内的其他掉落物作为目标
tag @e[type=item,distance=..1,limit=1,tag=!the_book,sort=nearest] add target_item

# 3. 校验目标是否属于合法的装备类 (读取我们刚才写的 enchantable 标签)
execute if items entity @e[type=item,tag=target_item,limit=1] contents #uhc:enchantable run tag @e[tag=target_item,limit=1] add valid_target

# 4. 如果目标合法，把书本内部的 custom_data 提取进内存存储
execute if entity @e[type=item,tag=valid_target] run data modify storage uhc:temp enchant set from entity @s Item.components."minecraft:custom_data".uhc_enchant

# 5. 调用宏函数，将内存中的参数 (id 和 lvl) 传过去执行附魔覆盖
execute if entity @e[type=item,tag=valid_target] run function uhc:enchant_apply with storage uhc:temp enchant

# 6. 打扫战场，清理标签
tag @e remove the_book
tag @e remove target_item
tag @e remove valid_target