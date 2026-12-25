#pragma once

// OpenGL 只是一份規格，函式的實作在顯卡驅動裡，位址要到執行時才查得到。
// 這裡把每個用到的函式宣告成「函式指標」，再由 loadGL() 填入位址。

#define NOMINMAX            // glcorearb.h 會引入 windows.h，避免它定義 min/max 巨集
#include <GL/glcorearb.h>   // 只提供型別 (PFNGL...PROC) 和常數 (GL_...)

// 要用新的 OpenGL 函式時，在這張清單加一行就好。
#define GL_FUNCTIONS(X)              \
    X(PFNGLGETSTRINGPROC, glGetString) \
    X(PFNGLVIEWPORTPROC, glViewport)   \
    X(PFNGLCLEARCOLORPROC, glClearColor) \
    X(PFNGLCLEARPROC, glClear)

// extern：告訴其他檔案「這些指標存在」，真正的變數在 GLLoader.cpp。
#define GL_DECLARE(type, name) extern type name;
GL_FUNCTIONS(GL_DECLARE)
#undef GL_DECLARE

// 必須在 OpenGL context 建立之後呼叫。有函式找不到時回傳 false。
bool loadGL();
