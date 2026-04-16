cmake_minimum_required(VERSION 3.28)
project(TradeSystem VERSION 1.0.0 LANGUAGES CXX)

# 设置 C++ 标准
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# 自动处理 Qt 的元对象编译
set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTOUIC ON)
set(CMAKE_AUTORCC ON)

# 查找 Qt 
find_package(Qt6 REQUIRED COMPONENTS Widgets Network) 
find_package(Python3 COMPONENTS Interpreter REQUIRED)

# 包含子目录 (按模块组织)
add_subdirectory(src)
add_subdirectory(ui)

