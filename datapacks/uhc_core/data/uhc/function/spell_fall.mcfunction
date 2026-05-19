# 1. 剥夺进度以便下次触发
advancement revoke @s only uhc:consume_fall

# 2. 震撼的音效与公屏提示
playsound minecraft:entity.warden.sonic_boom master @a ~ ~ ~ 1 1
playsound minecraft:block.pointed_dripstone.fall master @a ~ ~ ~ 1 0.5
tellraw @a ["",{"text":"\u2604 ","color":"gold"},{"selector":"@s","color":"yellow"},{"text":" 撕裂了天空！一场致命的石雨降临了！","color":"gold"}]

# 3. 核心机制：利用 rotated 强行改变朝向，然后用局部坐标 ^ ^ ^ 召唤方块
# 这样无论玩家朝向哪里，滴水石阵列都会是一个完美的正圆

# --- 半径为 3 的内圈 (生成高度为 5，分布在 0, 90, 180, 270 四个角度) ---
execute at @s rotated 0 0 run summon falling_block ^ ^5 ^3 {BlockState:{Name:"minecraft:pointed_dripstone",Properties:{vertical_direction:"down",thickness:"tip"}},DropItem:0b,HurtEntities:1b,FallHurtAmount:3.0f,FallHurtMax:40,Time:1}
execute at @s rotated 90 0 run summon falling_block ^ ^5 ^3 {BlockState:{Name:"minecraft:pointed_dripstone",Properties:{vertical_direction:"down",thickness:"tip"}},DropItem:0b,HurtEntities:1b,FallHurtAmount:3.0f,FallHurtMax:40,Time:1}
execute at @s rotated 180 0 run summon falling_block ^ ^5 ^3 {BlockState:{Name:"minecraft:pointed_dripstone",Properties:{vertical_direction:"down",thickness:"tip"}},DropItem:0b,HurtEntities:1b,FallHurtAmount:3.0f,FallHurtMax:40,Time:1}
execute at @s rotated 270 0 run summon falling_block ^ ^5 ^3 {BlockState:{Name:"minecraft:pointed_dripstone",Properties:{vertical_direction:"down",thickness:"tip"}},DropItem:0b,HurtEntities:1b,FallHurtAmount:3.0f,FallHurtMax:40,Time:1}

# --- 半径为 4 的外圈 (生成高度为 5，穿插在 45, 135, 225, 315 四个角度) ---
execute at @s rotated 45 0 run summon falling_block ^ ^5 ^4 {BlockState:{Name:"minecraft:pointed_dripstone",Properties:{vertical_direction:"down",thickness:"tip"}},DropItem:0b,HurtEntities:1b,FallHurtAmount:3.0f,FallHurtMax:40,Time:1}
execute at @s rotated 135 0 run summon falling_block ^ ^5 ^4 {BlockState:{Name:"minecraft:pointed_dripstone",Properties:{vertical_direction:"down",thickness:"tip"}},DropItem:0b,HurtEntities:1b,FallHurtAmount:3.0f,FallHurtMax:40,Time:1}
execute at @s rotated 225 0 run summon falling_block ^ ^5 ^4 {BlockState:{Name:"minecraft:pointed_dripstone",Properties:{vertical_direction:"down",thickness:"tip"}},DropItem:0b,HurtEntities:1b,FallHurtAmount:3.0f,FallHurtMax:40,Time:1}
execute at @s rotated 315 0 run summon falling_block ^ ^5 ^4 {BlockState:{Name:"minecraft:pointed_dripstone",Properties:{vertical_direction:"down",thickness:"tip"}},DropItem:0b,HurtEntities:1b,FallHurtAmount:3.0f,FallHurtMax:40,Time:1}