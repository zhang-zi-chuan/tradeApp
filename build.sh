#!/bin/bash

# --- 获取参数 ---
TYPE=${1:-debug}
TYPE=$(echo "$TYPE" | tr '[:upper:]' '[:lower:]')

# --- 逻辑判断：映射到 CMakePresets.json 中的真实名称 ---
if [ "$TYPE" == "debug" ]; then
    # 注意：这里的名字必须与 cmake --list-presets 查出来的一致
    CONFIG_PRESET="tradeApp Debug"
    BUILD_PRESET="tradeApp Debug" 
elif [ "$TYPE" == "release" ]; then
    CONFIG_PRESET="tradeApp Release"
    BUILD_PRESET="tradeApp Release"
else
    echo "Usage: $0 [debug|release]"
    exit 1
fi

echo "--- Current Mode: $TYPE (Preset: $CONFIG_PRESET) ---"

# --- 执行区 ---

# 1. 配置 (Configure)
# 注意：$CONFIG_PRESET 必须放在双引号中，因为它包含空格
cmake --preset "$CONFIG_PRESET"
if [ $? -ne 0 ]; then
    echo "Configuration failed!"
    exit 1
fi

# 2. 编译并安装 (Build & Install)
# 注意：如果你的 CMakePresets.json 里没有专门的 buildPresets，
# 也可以直接用 cmake --build build 来编译
cmake --build --preset "$BUILD_PRESET" --target install
if [ $? -ne 0 ]; then
    echo "Build failed!"
    exit 1
fi

echo "--- Successfully installed to ./dist ---"