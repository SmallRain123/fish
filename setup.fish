#!/usr/bin/env fish
# 自动安装fisher + 批量安装fish插件
set plugin_file "plugins.txt"

# 检查fish本体是否存在
if not command -v fish >/dev/null
    echo "❌ 系统没有安装fish，请先执行系统安装命令："
    echo "CentOS: dnf install fish"
    echo "Ubuntu: apt install fish"
    exit 1
end

# 检查当前shell是不是fish
set current_shell (basename $SHELL)
if test $current_shell != "fish"
    echo "⚠️ 当前不是fish shell，请先执行 fish 进入fish环境再运行脚本"
    exit 1
end

# 检测fisher，不存在则安装
if not command -v fisher >/dev/null
    echo "🔍 未检测到 fisher，开始安装 fisher 本体..."
    curl -sL https://cdn.jsdelivr.net/gh/jorgebucaran/fisher@main/functions/fisher.fish | source
    fisher install jorgebucaran/fisher
    # 关键：重新加载fisher函数，source脚本场景必须加这一行
    source ~/.config/fish/functions/fisher.fish
end

# 校验插件清单文件
if not test -f $plugin_file
    echo "❌ 错误：找不到文件 $plugin_file"
    exit 1
end

# 读取文件，过滤注释、空行
set plugins (cat $plugin_file | grep -v '^#' | string trim | grep -v '^$')

if test (count $plugins) -eq 0
    echo "ℹ️ fish-plugins.txt内没有待安装插件"
    exit 0
end

echo "📋 即将批量安装插件："
printf "%s\n" $plugins
echo "-----------------------------------------"

fisher install $plugins

echo "✅ 全部执行完成！"
echo "👉 新开fish终端，执行 fisher list 查看插件列表"

