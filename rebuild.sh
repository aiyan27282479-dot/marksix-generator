#!/bin/bash
# 用舊版 pyjnius 重新打包

cd /Users/aiyan/.openclaw/workspace/marksix_app

# 修改 buildozer.spec 用舊版 pyjnius
sed -i '' 's/requirements = python3,kivy==2.2.1/requirements = python3,kivy==2.1.0,pyjnius==1.4.2/' buildozer.spec

# 清理 build
rm -rf .buildozer

# 重新打包
source ../venv310/bin/activate
export PATH="/opt/homebrew/opt/openjdk@17/bin:$PATH"
export JAVA_HOME="/opt/homebrew/opt/openjdk@17"

buildozer android debug 2>&1 | tee build_v2.log
