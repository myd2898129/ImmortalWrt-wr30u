#!/bin/bash
#
# https://github.com/P3TERX/Actions-OpenWrt
# File name: diy-part1.sh
# Description: OpenWrt DIY script part 1 (Before Update feeds)
#
# Copyright (c) 2019-2024 P3TERX <https://p3terx.com>
#
# This is free software, licensed under the MIT License.
# See /LICENSE for more information.
#
git clone https://github.com/sirpdboy/luci-app-ddns-go.git package/ddns-go
git clone -b v1.3.2 --single-branch https://github.com/huladabang/luci-theme-maofan.git package/luci-theme-maofan
git clone -b v1.3.2 --single-branch https://github.com/huladabang/luci-theme-maofan.git package/luci-app-maofan
git clone -b v1.3.2 --single-branch https://github.com/huladabang/luci-theme-maofan.git package/maofan-data
git clone -b v1.3.2 --single-branch https://github.com/huladabang/luci-theme-maofan.git package/maofan-stun
