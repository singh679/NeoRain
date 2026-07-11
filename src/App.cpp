#include "App.h"
#include "MonitorManager.h"
#include <algorithm>
#include <chrono>
#include <thread>

int App::Run(AppMode mode, HWND previewParent)
{
    m_cfg = AppConfig::LoadOrCreateDefault();

    if (mode == AppMode::FullScreen)
        CreateFullScreenWindows();
    else if (mode == AppMode::Preview)
        CreatePreviewWindow(previewParent);

    MessageLoop();

    for (auto& w : m_windows)
        w->Destroy();

    return 0;
}

void App::CreateFullScreenWindows()
{
    for (const auto& mon : EnumerateMonitors())
    {
        auto win = std::make_unique<ScreensaverWindow>();
        if (win->Create(m_cfg, mon.bounds, WindowMode::FullScreen))
            m_windows.push_back(std::move(win));
        // If a monitor's window fails to create (e.g. driver hiccup), we just
        // skip it rather than aborting the whole screensaver.
    }
}

void App::CreatePreviewWindow(HWND parent)
{
    RECT client{};
    GetClientRect(parent, &client);

    auto win = std::make_unique<ScreensaverWindow>();
    if (win->Create(m_cfg, client, WindowMode::Preview, parent))
        m_windows.push_back(std::move(win));
}

void App::MessageLoop()
{
    using clock = std::chrono::steady_clock;

    if (m_windows.empty())
        return;

    int fps = m_cfg.targetFps > 0 ? m_cfg.targetFps : 60;
    auto frameBudget = std::chrono::milliseconds(1000 / fps);

    auto last = clock::now();
    bool running = true;

    while (running)
    {
        MSG msg;
        while (PeekMessageW(&msg, nullptr, 0, 0, PM_REMOVE))
        {
            if (msg.message == WM_QUIT)
            {
                running = false;
                break;
            }
            TranslateMessage(&msg);
            DispatchMessageW(&msg);
        }
        if (!running) break;

        auto frameStart = clock::now();
        float dt = std::chrono::duration<float>(frameStart - last).count();
        last = frameStart;
        dt = std::min(dt, 0.05f); // clamp large stalls (e.g. a debugger break)

        for (auto& w : m_windows)
        {
            if (w->ShouldClose())
            {
                running = false;
                break;
            }
            w->Update(dt);
            w->Render();
        }
        if (!running) break;

        auto elapsed = clock::now() - frameStart;
        if (elapsed < frameBudget)
            std::this_thread::sleep_for(frameBudget - elapsed);
    }
}
