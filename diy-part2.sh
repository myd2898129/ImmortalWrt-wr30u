#!/bin/bash
#
# https://github.com/P3TERX/Actions-OpenWrt
# File name: diy-part2.sh
# Description: OpenWrt DIY script part 2 (After Update feeds)
#
# Copyright (c) 2019-2024 P3TERX <https://p3terx.com>
#
# This is free software, licensed under the MIT License.
# See /LICENSE for more information.
#

# Modify default IP
sed -i 's/192.168.1.1/192.168.31.1/g' package/base-files/files/bin/config_generate

# Modify default theme
#sed -i 's/luci-theme-bootstrap/luci-theme-Maofan/g' feeds/luci/collections/luci/Makefile
# 设置 MaoFan 为默认主题
#cat > package/base-files/files/etc/uci-defaults/99-default-maofan-theme << 'EOF'
#!/bin/sh
# 设置默认主题为 maofan
#uci set luci.main.theme='maofan'
# 设置静态资源路径（请根据 MaoFan 主题实际的 htdocs 目录名称进行核对）
#uci set luci.main.mediaurlbase='/luci-static/maofan'
#uci commit luci
#exit 0
#EOF
# 修改默认主题
sed -i 's/luci-theme-bootstrap/luci-theme-maofan/g' $(find ./feeds/luci/collections/ -type f -name "Makefile")
# Modify hostname
#sed -i 's/ImmortalWrt/FastRhino/g' package/base-files/files/bin/config_generate
