# ==========================================
# [SUHC] 队伍初始化与防误伤设置
# ==========================================

# 1. 彻底清理旧队伍 (防残留)
team remove red
team remove yellow
team remove blue
team remove green

# 2. 创建四个队伍
team add red "Team Red"
team add yellow "Team Yellow"
team add blue "Team Blue"
team add green "Team Green"

# 3. 设置队伍颜色 (将影响玩家名字颜色和发光颜色)
team modify red color red
team modify yellow color gold
team modify blue color blue
team modify green color green

# 4. UHC 标准规则：关闭队友伤害，允许看到隐身的队友
team modify red friendlyFire false
team modify red seeFriendlyInvisibles true

team modify yellow friendlyFire false
team modify yellow seeFriendlyInvisibles true

team modify blue friendlyFire false
team modify blue seeFriendlyInvisibles true

team modify green friendlyFire false
team modify green seeFriendlyInvisibles true

# (可选) 设置前缀，让聊天框更美观
team modify red prefix {"text":"red ","color":"red"}
team modify yellow prefix {"text":"yellow ","color":"gold"}
team modify blue prefix {"text":"blue ","color":"blue"}
team modify green prefix {"text":"green ","color":"green"}