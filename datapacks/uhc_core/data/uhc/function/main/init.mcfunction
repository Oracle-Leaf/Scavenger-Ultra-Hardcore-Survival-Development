# ==========================================
# [SUHC] 核心初始化模块 (灵感来源: Bingo full_init)
# ==========================================

# 1. 播放重载成功提示
tellraw @a {"text":"[SUHC Core] 系统核心重载成功！","color":"green"}

# 2. 建立所有必要的计分板 (如果已有则忽略)
scoreboard objectives add uhc_state dummy "游戏状态"
scoreboard objectives add game_timer dummy "游戏计时器"
scoreboard objectives add current_lvl dummy
scoreboard objectives add book_lvl dummy
# 坐标计算相关计分板 (非常关键！)
scoreboard objectives add x_pos dummy
scoreboard objectives add z_pos dummy
scoreboard objectives add x_rel dummy "相对X坐标"
scoreboard objectives add z_rel dummy "相对Z坐标"

# 统计相关
scoreboard objectives add deaths deathCount
scoreboard objectives add alive_count dummy


# 巫毒计时器：记录剩余的 Tick 数
scoreboard objectives add voodoo_time dummy
# 诅咒计时器：记录剩余的 Tick 数
scoreboard objectives add curse_time dummy

# 创建专用的常量计分板
scoreboard objectives add math dummy

# 初始化巫毒和诅咒需要的常量
scoreboard players set #100_const math 100
scoreboard players set #200_const math 200

# 声明平局投票的触发器
scoreboard objectives add vote_draw trigger

# 3. 设置 Tab 列表显示
# 将 z_rel (相对Z坐标) 挂载到按Tab时的玩家列表上
scoreboard objectives setdisplay list z_rel

# 4. 初始化远端战场的虚拟中心点
# 在大厅时默认为 0，游戏开始时将被随机覆盖
scoreboard players set #center_x x_pos 0
scoreboard players set #center_z z_pos 0

# 5. 初始化游戏状态 (如果是第一次加载，设为0)
execute unless score Global uhc_state matches 0.. run scoreboard players set Global uhc_state 0



# 7. 调用你写好的队伍初始化逻辑
# 注意：请确保你把之前的 init_teams.mcfunction 移到了 uhc:main/ 文件夹下
function uhc:main/init_teams
