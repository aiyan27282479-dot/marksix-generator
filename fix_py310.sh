#!/bin/bash
# 降級到 Python 3.10 再打包

cd /Users/aiyan/.openclaw/workspace

# 安裝 Python 3.10
brew install python@3.10

# 建立新虛擬環境
rm -rf venv310
/opt/homebrew/opt/python@3.10/bin/python3 -m venv venv310
source venv310/bin/activate

# 安裝依賴
pip install buildozer cython kivy

# 清理舊 build
cd marksix_app
rm -rf .buildozer

# 重新打包
buildozer android debug 2>&1 | tee build.log
