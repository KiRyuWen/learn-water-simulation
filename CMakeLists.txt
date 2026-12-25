cmake_minimum_required(VERSION 3.25)
project(water LANGUAGES C CXX)   # GLFW 是用 C 寫的，所以兩種語言都要

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

# 第一次建置時自動下載 GLFW 原始碼，雜湊不符就會失敗。
include(FetchContent)
set(GLFW_BUILD_DOCS OFF CACHE BOOL "" FORCE)
set(GLFW_BUILD_TESTS OFF CACHE BOOL "" FORCE)
set(GLFW_BUILD_EXAMPLES OFF CACHE BOOL "" FORCE)
set(GLFW_INSTALL OFF CACHE BOOL "" FORCE)
FetchContent_Declare(glfw
    URL https://github.com/glfw/glfw/releases/download/3.5.1/glfw-3.5.1.zip
    URL_HASH SHA256=ea79bc5feffc254c87291980c2d0bce9acebb68c4983b79f961dcd2cb8a611a0)
FetchContent_MakeAvailable(glfw)

add_executable(water
    src/main.cpp
    src/platform/Window.cpp
    src/gfx/GLLoader.cpp)
target_include_directories(water PRIVATE src)
target_compile_options(water PRIVATE -Wall -Wextra)
target_link_libraries(water PRIVATE glfw)
target_link_options(water PRIVATE -static)   # 執行檔不依賴編譯器附的 DLL
