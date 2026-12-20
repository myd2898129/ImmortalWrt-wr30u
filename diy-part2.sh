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
sed -i '/set luci.main.mediaurlbase/d' feeds/luci/themes/luci-theme-bootstrap/root/etc/uci-defaults/30_luci-theme-bootstrap
# ===== 默认主题锁定 maofan =====
sed -i "s|option mediaurlbase '.*'|option mediaurlbase '/luci-static/maofan'|g" \
  feeds/luci/modules/luci-base/root/etc/config/luci

# Modify hostname
#sed -i 's/ImmortalWrt/FastRhino/g' package/base-files/files/bin/config_generate
