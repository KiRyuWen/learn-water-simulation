#include "platform/Window.h"

#define GLFW_INCLUDE_NONE
#include <GLFW/glfw3.h>

#include <iostream>
#include <stdexcept>

Window::Window(int width, int height, const char* title) {
    glfwSetErrorCallback([](int code, const char* message) {
        std::cerr << "GLFW error " << code << ": " << message << "\n";
    });
    if (!glfwInit()) throw std::runtime_error("glfwInit failed");

    // 要求 4.6 core profile：沒有舊式的 glBegin/glEnd，只能用現代寫法。
    glfwWindowHint(GLFW_CONTEXT_VERSION_MAJOR, 4);
    glfwWindowHint(GLFW_CONTEXT_VERSION_MINOR, 6);
    glfwWindowHint(GLFW_OPENGL_PROFILE, GLFW_OPENGL_CORE_PROFILE);

    handle_ = glfwCreateWindow(width, height, title, nullptr, nullptr);
    if (!handle_) {
        // 建構子丟出例外時解構子不會執行，所以要自己清理。
        glfwTerminate();
        throw std::runtime_error("Could not create an OpenGL 4.6 window");
    }

    // context 綁定在執行緒上。綁定之後，這個執行緒才能呼叫 OpenGL。
    glfwMakeContextCurrent(handle_);
    glfwSwapInterval(1);   // 垂直同步：等螢幕更新才換頁，避免畫面撕裂

    glfwSetKeyCallback(handle_, [](GLFWwindow* window, int key, int, int action, int) {
        if (key == GLFW_KEY_ESCAPE && action == GLFW_PRESS) {
            glfwSetWindowShouldClose(window, GLFW_TRUE);
        }
    });
}

Window::~Window() {
    glfwDestroyWindow(handle_);
    glfwTerminate();
}

bool Window::shouldClose() const { return glfwWindowShouldClose(handle_); }
void Window::pollEvents() { glfwPollEvents(); }
void Window::swapBuffers() { glfwSwapBuffers(handle_); }
double Window::time() const { return glfwGetTime(); }

void Window::framebufferSize(int& width, int& height) const {
    glfwGetFramebufferSize(handle_, &width, &height);
}
