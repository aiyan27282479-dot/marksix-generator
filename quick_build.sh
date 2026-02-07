#!/bin/bash
# 快速打包 APK
# 用法: ./quick_build.sh

cd /Users/aiyan/.openclaw/workspace/marksix_app

echo "🚀 快速打包 APK..."

# 設定環境
export JAVA_HOME="/opt/homebrew/opt/openjdk@17"
export PATH="$JAVA_HOME/bin:$PATH"
source ../venv310/bin/activate

# 清理舊 build（可選）
if [ "$1" == "clean" ]; then
    echo "🧹 清理舊 build..."
    rm -rf .buildozer/android/platform/build-*
fi

# 開始打包
echo "📦 開始打包..."
buildozer android debug 2>&1 | tee build.log

echo ""
echo "✅ 完成！"
echo "📱 APK 位置: ./bin/marksix-1.0-arm64-v8a_debug.apk"
