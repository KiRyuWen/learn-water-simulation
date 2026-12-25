#pragma once

struct GLFWwindow;   // 前置宣告：使用 Window 的檔案不需要知道 GLFW

// 視窗與它的 OpenGL 4.6 context。
// RAII：建構時取得資源，解構時自動釋放，所以不會忘記關閉。
class Window {
public:
    Window(int width, int height, const char* title);   // 失敗時丟出 std::runtime_error
    ~Window();

    // 視窗只能有一個擁有者。如果可以複製，兩個物件會重複釋放同一個視窗。
    Window(const Window&) = delete;
    Window& operator=(const Window&) = delete;

    bool shouldClose() const;
    void pollEvents();     // 處理鍵盤、滑鼠和視窗事件
    void swapBuffers();    // 把畫好的後緩衝區換到螢幕上

    // 實際的像素大小。螢幕有縮放時，會和視窗的邏輯大小不同。
    void framebufferSize(int& width, int& height) const;
    double time() const;   // 程式啟動後經過的秒數

private:
    GLFWwindow* handle_ = nullptr;
};
