#!/bin/sh

# 从弹窗客户端继承的 TMUX 环境变量中获取外层会话 ID
parent_id=${TMUX##*,}

# 切换外层会话的指定窗口
exec tmux select-window -t "\$${parent_id}:=$1"
