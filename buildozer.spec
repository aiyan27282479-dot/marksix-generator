[app]

# 標題
title = Mark Six Generator

# 包名
package.name = marksix

# 域名
package.domain = com.lekzai

# 主程式檔案
source.dir = .

# 主程式入口
source.include_exts = py,png,jpg,kv,atlas,ttf

# 版本
version = 1.0

# 依賴
requirements = python3,kivy==2.1.0,pyjnius==1.4.2

# 權限
android.permissions = INTERNET

# API 級別
android.api = 33
android.minapi = 21
android.ndk = 25b
android.sdk = 33

# 架構 (只打 arm64-v8a 加快打包)
android.archs = arm64-v8a

# 禁止旋轉
android.disable_orientation = False

# 全螢幕
android.fullscreen = 0

[buildozer]

# 日誌級別
log_level = 2

# 警告模式
warn_on_root = 1
