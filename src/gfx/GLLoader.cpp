#include "gfx/GLLoader.h"

#define GLFW_INCLUDE_NONE   // 不要讓 GLFW 引入舊版的 GL/gl.h
#include <GLFW/glfw3.h>

#include <iostream>

// 展開後就是：PFNGLCLEARPROC glClear = nullptr; ...
#define GL_DEFINE(type, name) type name = nullptr;
GL_FUNCTIONS(GL_DEFINE)
#undef GL_DEFINE

bool loadGL() {
    bool ok = true;
    // #name 會把函式名稱變成字串，例如 "glClear"。
#define GL_LOAD(type, name)                                          \
    name = reinterpret_cast<type>(glfwGetProcAddress(#name));        \
    if (!name) {                                                     \
        std::cerr << "OpenGL function not found: " #name "\n";       \
        ok = false;                                                  \
    }
    GL_FUNCTIONS(GL_LOAD)
#undef GL_LOAD
    return ok;
}
