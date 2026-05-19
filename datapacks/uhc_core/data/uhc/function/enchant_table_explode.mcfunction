# 1. 剥夺进度以允许重复触发
advancement revoke @s only uhc:interact_enchant_table

# 2. 沿玩家视线追踪被点击的附魔台（精度 0.5 格，最远覆盖生存模式 5 格交互距离）
# 一旦检测到附魔台，生成爆炸威力为 5 的苦力怕，并施加隐身效果，最后替换为空气
execute at @s anchored eyes positioned ^ ^ ^0.5 if block ~ ~ ~ minecraft:enchanting_table align xyz positioned ~0.5 ~0.5 ~0.5 run summon creeper ~ ~ ~ {ExplosionRadius:5b,Fuse:0,ignited:1b}
execute at @s anchored eyes positioned ^ ^ ^0.5 if block ~ ~ ~ minecraft:enchanting_table run effect give @e[type=creeper,limit=1,sort=nearest] minecraft:invisibility 100 0 true
execute at @s anchored eyes positioned ^ ^ ^0.5 if block ~ ~ ~ minecraft:enchanting_table run setblock ~ ~ ~ air

execute at @s anchored eyes positioned ^ ^ ^1.0 if block ~ ~ ~ minecraft:enchanting_table align xyz positioned ~0.5 ~0.5 ~0.5 run summon creeper ~ ~ ~ {ExplosionRadius:5b,Fuse:0,ignited:1b}
execute at @s anchored eyes positioned ^ ^ ^1.0 if block ~ ~ ~ minecraft:enchanting_table run effect give @e[type=creeper,limit=1,sort=nearest] minecraft:invisibility 100 0 true
execute at @s anchored eyes positioned ^ ^ ^1.0 if block ~ ~ ~ minecraft:enchanting_table run setblock ~ ~ ~ air

execute at @s anchored eyes positioned ^ ^ ^1.5 if block ~ ~ ~ minecraft:enchanting_table align xyz positioned ~0.5 ~0.5 ~0.5 run summon creeper ~ ~ ~ {ExplosionRadius:5b,Fuse:0,ignited:1b}
execute at @s anchored eyes positioned ^ ^ ^1.5 if block ~ ~ ~ minecraft:enchanting_table run effect give @e[type=creeper,limit=1,sort=nearest] minecraft:invisibility 100 0 true
execute at @s anchored eyes positioned ^ ^ ^1.5 if block ~ ~ ~ minecraft:enchanting_table run setblock ~ ~ ~ air

execute at @s anchored eyes positioned ^ ^ ^2.0 if block ~ ~ ~ minecraft:enchanting_table align xyz positioned ~0.5 ~0.5 ~0.5 run summon creeper ~ ~ ~ {ExplosionRadius:5b,Fuse:0,ignited:1b}
execute at @s anchored eyes positioned ^ ^ ^2.0 if block ~ ~ ~ minecraft:enchanting_table run effect give @e[type=creeper,limit=1,sort=nearest] minecraft:invisibility 100 0 true
execute at @s anchored eyes positioned ^ ^ ^2.0 if block ~ ~ ~ minecraft:enchanting_table run setblock ~ ~ ~ air

execute at @s anchored eyes positioned ^ ^ ^2.5 if block ~ ~ ~ minecraft:enchanting_table align xyz positioned ~0.5 ~0.5 ~0.5 run summon creeper ~ ~ ~ {ExplosionRadius:5b,Fuse:0,ignited:1b}
execute at @s anchored eyes positioned ^ ^ ^2.5 if block ~ ~ ~ minecraft:enchanting_table run effect give @e[type=creeper,limit=1,sort=nearest] minecraft:invisibility 100 0 true
execute at @s anchored eyes positioned ^ ^ ^2.5 if block ~ ~ ~ minecraft:enchanting_table run setblock ~ ~ ~ air

execute at @s anchored eyes positioned ^ ^ ^3.0 if block ~ ~ ~ minecraft:enchanting_table align xyz positioned ~0.5 ~0.5 ~0.5 run summon creeper ~ ~ ~ {ExplosionRadius:5b,Fuse:0,ignited:1b}
execute at @s anchored eyes positioned ^ ^ ^3.0 if block ~ ~ ~ minecraft:enchanting_table run effect give @e[type=creeper,limit=1,sort=nearest] minecraft:invisibility 100 0 true
execute at @s anchored eyes positioned ^ ^ ^3.0 if block ~ ~ ~ minecraft:enchanting_table run setblock ~ ~ ~ air

execute at @s anchored eyes positioned ^ ^ ^3.5 if block ~ ~ ~ minecraft:enchanting_table align xyz positioned ~0.5 ~0.5 ~0.5 run summon creeper ~ ~ ~ {ExplosionRadius:5b,Fuse:0,ignited:1b}
execute at @s anchored eyes positioned ^ ^ ^3.5 if block ~ ~ ~ minecraft:enchanting_table run effect give @e[type=creeper,limit=1,sort=nearest] minecraft:invisibility 100 0 true
execute at @s anchored eyes positioned ^ ^ ^3.5 if block ~ ~ ~ minecraft:enchanting_table run setblock ~ ~ ~ air

execute at @s anchored eyes positioned ^ ^ ^4.0 if block ~ ~ ~ minecraft:enchanting_table align xyz positioned ~0.5 ~0.5 ~0.5 run summon creeper ~ ~ ~ {ExplosionRadius:5b,Fuse:0,ignited:1b}
execute at @s anchored eyes positioned ^ ^ ^4.0 if block ~ ~ ~ minecraft:enchanting_table run effect give @e[type=creeper,limit=1,sort=nearest] minecraft:invisibility 100 0 true
execute at @s anchored eyes positioned ^ ^ ^4.0 if block ~ ~ ~ minecraft:enchanting_table run setblock ~ ~ ~ air

execute at @s anchored eyes positioned ^ ^ ^4.5 if block ~ ~ ~ minecraft:enchanting_table align xyz positioned ~0.5 ~0.5 ~0.5 run summon creeper ~ ~ ~ {ExplosionRadius:5b,Fuse:0,ignited:1b}
execute at @s anchored eyes positioned ^ ^ ^4.5 if block ~ ~ ~ minecraft:enchanting_table run effect give @e[type=creeper,limit=1,sort=nearest] minecraft:invisibility 100 0 true
execute at @s anchored eyes positioned ^ ^ ^4.5 if block ~ ~ ~ minecraft:enchanting_table run setblock ~ ~ ~ air

execute at @s anchored eyes positioned ^ ^ ^5.0 if block ~ ~ ~ minecraft:enchanting_table align xyz positioned ~0.5 ~0.5 ~0.5 run summon creeper ~ ~ ~ {ExplosionRadius:5b,Fuse:0,ignited:1b}
execute at @s anchored eyes positioned ^ ^ ^5.0 if block ~ ~ ~ minecraft:enchanting_table run effect give @e[type=creeper,limit=1,sort=nearest] minecraft:invisibility 100 0 true
execute at @s anchored eyes positioned ^ ^ ^5.0 if block ~ ~ ~ minecraft:enchanting_table run setblock ~ ~ ~ air