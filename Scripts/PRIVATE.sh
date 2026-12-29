#!/bin/bash
# SPDX-License-Identifier: MIT
# 私有插件源扩展（上游官方扩展点）
# 由 Scripts/Packages.sh 末尾 source 调用，此时 feeds 已 install 完成，
# 因此可以安全地往 ./package 注入外部插件，并调用 UPDATE_PACKAGE 更新版本。

# ---------- 追加/更新插件源 ----------
UPDATE_PACKAGE "lucky" "gdy666/luci-app-lucky" "main"
UPDATE_PACKAGE "oxidns" "svenshi/luci-app-oxidns" "main"

# ---------- AdGuard Home 管理中心（lite）----------
# 上游 feed 里的 adguardhome 包需要清掉，避免与 lite 版同名冲突；
# lite 版源码在仓库 src/ 子目录下，需克隆后提取到 ./package。
rm -rf ./package/luci-app-adguardhome ./package/luci-app-adguardhome-lite
for d in $(find ./feeds/luci/ ./feeds/packages/ -maxdepth 3 -type d -iname "*adguardhome*" 2>/dev/null); do
	rm -rf "$d"
done
rm -rf /tmp/agh-lite
git clone --depth=1 --single-branch --branch main https://github.com/Ozero-top/luci-app-adguardhome-lite.git /tmp/agh-lite || {
	echo "agh-lite: clone failed"; exit 1;
}
if [ -d /tmp/agh-lite/src/luci-app-adguardhome-lite ]; then
	cp -rf /tmp/agh-lite/src/luci-app-adguardhome-lite ./package/
else
	echo "agh-lite: src/luci-app-adguardhome-lite not found"; exit 1
fi
rm -rf /tmp/agh-lite
