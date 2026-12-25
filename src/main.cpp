#include "gfx/GLLoader.h"
#include "platform/Window.h"

#include <cmath>
#include <exception>
#include <iostream>

int main() {
    try {
        // 順序很重要：先有視窗和 context，才能載入函式，最後才能呼叫 gl 函式。
        Window window(1280, 720, "Water - stage 0");
        if (!loadGL()) return 1;

        std::cout << "GPU:    " << glGetString(GL_RENDERER) << "\n"
                  << "OpenGL: " << glGetString(GL_VERSION) << std::endl;

        // 主迴圈：每跑一圈就是一幀。
        while (!window.shouldClose()) {
            window.pollEvents();

            int width, height;
            window.framebufferSize(width, height);
            glViewport(0, 0, width, height);   // 視窗大小改變時，繪圖範圍也要跟著變

            // 亮度隨時間緩慢變化，看得出主迴圈一直在跑。
            const float pulse = 0.5f + 0.5f * std::sin(static_cast<float>(window.time()));
            glClearColor(0.02f, 0.30f + 0.15f * pulse, 0.50f + 0.20f * pulse, 1.0f);
            glClear(GL_COLOR_BUFFER_BIT);

            window.swapBuffers();
        }
    } catch (const std::exception& e) {
        std::cerr << "Error: " << e.what() << "\n";
        return 1;
    }
}
