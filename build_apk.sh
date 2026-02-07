#!/bin/bash
# 六合彩 App 打包腳本
# 使用方法：返屋企後喺 Terminal 打：bash build_apk.sh

echo "=========================================="
echo "🎲 六合彩 Android App 打包腳本"
echo "=========================================="
echo ""

# 去到正確目錄
cd "$(dirname "$0")"

# 檢查虛擬環境
if [ ! -d "../venv311" ]; then
    echo "❌ 錯誤：找不到 venv311 虛擬環境"
    echo "請先確保已經創建 Python 3.11 環境"
    exit 1
fi

# 啟用虛擬環境
echo "📦 啟用 Python 3.11 虛擬環境..."
source ../venv311/bin/activate

# 檢查 buildozer
if ! command -v buildozer &> /dev/null; then
    echo "📥 安裝 buildozer..."
    pip install buildozer cython
fi

# 確保 main.py 存在
if [ ! -f "main.py" ]; then
    echo "📄 複製 main.py..."
    cp ../marksix_android_app.py main.py
fi

# 確保 buildozer.spec 存在
if [ ! -f "buildozer.spec" ]; then
    echo "⚠️ 警告：找不到 buildozer.spec"
fi

echo ""
echo "🚀 開始打包 APK..."
echo "⚠️  這個過程需要："
echo "   - 30-60 分鐘時間"
echo "   - 2-4GB 硬碟空間"
echo "   - 穩定的網絡連線"
echo ""
echo "按 Enter 開始，或按 Ctrl+C 取消..."
read

# 開始打包
buildozer android debug

# 檢查結果
if [ $? -eq 0 ]; then
    echo ""
    echo "✅ 打包成功！"
    echo "📱 APK 檔案位置："
    ls -lh bin/*.apk 2>/dev/null || echo "   ./bin/marksix-*.apk"
    echo ""
    echo "安裝到手機："
    echo "  buildozer android debug deploy run"
else
    echo ""
    echo "❌ 打包失敗，請檢查錯誤信息"
    echo "常見問題："
    echo "  1. 網絡不穩定 - 請檢查 Wi-Fi"
    echo "  2. 空間不足 - 需要 2-4GB 空間"
    echo "  3. 依賴缺失 - 請看錯誤信息安裝"
fi

echo ""
echo "按 Enter 結束..."
read
