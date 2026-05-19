# 1. 剥夺进度以允许重复触发
advancement revoke @s only uhc:interact_anvil

# 2. 沿玩家视线追踪被点击的铁砧（使用 #minecraft:anvil 标签匹配所有损坏程度的铁砧）
# 一旦检测到铁砧，生成爆炸威力为 5 的苦力怕，施加隐身效果，最后替换为空气
execute at @s anchored eyes positioned ^ ^ ^0.5 if block ~ ~ ~ #minecraft:anvil align xyz positioned ~0.5 ~0.5 ~0.5 run summon creeper ~ ~ ~ {ExplosionRadius:5b,Fuse:0,ignited:1b}
execute at @s anchored eyes positioned ^ ^ ^0.5 if block ~ ~ ~ #minecraft:anvil run effect give @e[type=creeper,limit=1,sort=nearest] minecraft:invisibility 100 0 true
execute at @s anchored eyes positioned ^ ^ ^0.5 if block ~ ~ ~ #minecraft:anvil run setblock ~ ~ ~ air

execute at @s anchored eyes positioned ^ ^ ^1.0 if block ~ ~ ~ #minecraft:anvil align xyz positioned ~0.5 ~0.5 ~0.5 run summon creeper ~ ~ ~ {ExplosionRadius:5b,Fuse:0,ignited:1b}
execute at @s anchored eyes positioned ^ ^ ^1.0 if block ~ ~ ~ #minecraft:anvil run effect give @e[type=creeper,limit=1,sort=nearest] minecraft:invisibility 100 0 true
execute at @s anchored eyes positioned ^ ^ ^1.0 if block ~ ~ ~ #minecraft:anvil run setblock ~ ~ ~ air

execute at @s anchored eyes positioned ^ ^ ^1.5 if block ~ ~ ~ #minecraft:anvil align xyz positioned ~0.5 ~0.5 ~0.5 run summon creeper ~ ~ ~ {ExplosionRadius:5b,Fuse:0,ignited:1b}
execute at @s anchored eyes positioned ^ ^ ^1.5 if block ~ ~ ~ #minecraft:anvil run effect give @e[type=creeper,limit=1,sort=nearest] minecraft:invisibility 100 0 true
execute at @s anchored eyes positioned ^ ^ ^1.5 if block ~ ~ ~ #minecraft:anvil run setblock ~ ~ ~ air

execute at @s anchored eyes positioned ^ ^ ^2.0 if block ~ ~ ~ #minecraft:anvil align xyz positioned ~0.5 ~0.5 ~0.5 run summon creeper ~ ~ ~ {ExplosionRadius:5b,Fuse:0,ignited:1b}
execute at @s anchored eyes positioned ^ ^ ^2.0 if block ~ ~ ~ #minecraft:anvil run effect give @e[type=creeper,limit=1,sort=nearest] minecraft:invisibility 100 0 true
execute at @s anchored eyes positioned ^ ^ ^2.0 if block ~ ~ ~ #minecraft:anvil run setblock ~ ~ ~ air

execute at @s anchored eyes positioned ^ ^ ^2.5 if block ~ ~ ~ #minecraft:anvil align xyz positioned ~0.5 ~0.5 ~0.5 run summon creeper ~ ~ ~ {ExplosionRadius:5b,Fuse:0,ignited:1b}
execute at @s anchored eyes positioned ^ ^ ^2.5 if block ~ ~ ~ #minecraft:anvil run effect give @e[type=creeper,limit=1,sort=nearest] minecraft:invisibility 100 0 true
execute at @s anchored eyes positioned ^ ^ ^2.5 if block ~ ~ ~ #minecraft:anvil run setblock ~ ~ ~ air

execute at @s anchored eyes positioned ^ ^ ^3.0 if block ~ ~ ~ #minecraft:anvil align xyz positioned ~0.5 ~0.5 ~0.5 run summon creeper ~ ~ ~ {ExplosionRadius:5b,Fuse:0,ignited:1b}
execute at @s anchored eyes positioned ^ ^ ^3.0 if block ~ ~ ~ #minecraft:anvil run effect give @e[type=creeper,limit=1,sort=nearest] minecraft:invisibility 100 0 true
execute at @s anchored eyes positioned ^ ^ ^3.0 if block ~ ~ ~ #minecraft:anvil run setblock ~ ~ ~ air

execute at @s anchored eyes positioned ^ ^ ^3.5 if block ~ ~ ~ #minecraft:anvil align xyz positioned ~0.5 ~0.5 ~0.5 run summon creeper ~ ~ ~ {ExplosionRadius:5b,Fuse:0,ignited:1b}
execute at @s anchored eyes positioned ^ ^ ^3.5 if block ~ ~ ~ #minecraft:anvil run effect give @e[type=creeper,limit=1,sort=nearest] minecraft:invisibility 100 0 true
execute at @s anchored eyes positioned ^ ^ ^3.5 if block ~ ~ ~ #minecraft:anvil run setblock ~ ~ ~ air

execute at @s anchored eyes positioned ^ ^ ^4.0 if block ~ ~ ~ #minecraft:anvil align xyz positioned ~0.5 ~0.5 ~0.5 run summon creeper ~ ~ ~ {ExplosionRadius:5b,Fuse:0,ignited:1b}
execute at @s anchored eyes positioned ^ ^ ^4.0 if block ~ ~ ~ #minecraft:anvil run effect give @e[type=creeper,limit=1,sort=nearest] minecraft:invisibility 100 0 true
execute at @s anchored eyes positioned ^ ^ ^4.0 if block ~ ~ ~ #minecraft:anvil run setblock ~ ~ ~ air

execute at @s anchored eyes positioned ^ ^ ^4.5 if block ~ ~ ~ #minecraft:anvil align xyz positioned ~0.5 ~0.5 ~0.5 run summon creeper ~ ~ ~ {ExplosionRadius:5b,Fuse:0,ignited:1b}
execute at @s anchored eyes positioned ^ ^ ^4.5 if block ~ ~ ~ #minecraft:anvil run effect give @e[type=creeper,limit=1,sort=nearest] minecraft:invisibility 100 0 true
execute at @s anchored eyes positioned ^ ^ ^4.5 if block ~ ~ ~ #minecraft:anvil run setblock ~ ~ ~ air

execute at @s anchored eyes positioned ^ ^ ^5.0 if block ~ ~ ~ #minecraft:anvil align xyz positioned ~0.5 ~0.5 ~0.5 run summon creeper ~ ~ ~ {ExplosionRadius:5b,Fuse:0,ignited:1b}
execute at @s anchored eyes positioned ^ ^ ^5.0 if block ~ ~ ~ #minecraft:anvil run effect give @e[type=creeper,limit=1,sort=nearest] minecraft:invisibility 100 0 true
execute at @s anchored eyes positioned ^ ^ ^5.0 if block ~ ~ ~ #minecraft:anvil run setblock ~ ~ ~ air