#pragma once
#include <string>

struct Config {
    // Visuals / ESP
    bool esp = false;
    bool esp_boxes = false;
    bool esp_skeleton = false;
    bool esp_snaplines = false;
    bool esp_names = false;
    bool esp_health = false;
    bool esp_distance = false;
    bool team_check = true;
    bool visible_only = false;
    float esp_max_distance = 200.0f;

    // Aim
    bool aimbot = false;
    bool silent_aim = false;
    int aim_mode = 0; // 0=legit, 1=rage
    int aim_bone = 0; // 0=head,1=chest,2=pelvis
    float fov = 60.0f;
    bool show_fov = true;
    float smooth = 6.0f;

    // Misc
    bool triggerbot = false;
    int trigger_delay_ms = 80;
    bool spinbot = false;
    float spinbot_speed = 20.0f;
    bool no_recoil = false;
    float no_recoil_strength = 70.0f;
    bool radar = false;
    bool crosshair = false;

    // Bypass
    bool bypass = false;
    bool bypass_auto_hide_injected = true; // automatic when bypass on

    // UI
    bool menu_open = true;
};

static Config g_cfg;

inline void PanicDisableAll() {
    g_cfg.esp = false;
    g_cfg.esp_boxes = false;
    g_cfg.esp_skeleton = false;
    g_cfg.esp_snaplines = false;
    g_cfg.esp_names = false;
    g_cfg.esp_health = false;
    g_cfg.esp_distance = false;
    g_cfg.aimbot = false;
    g_cfg.silent_aim = false;
    g_cfg.triggerbot = false;
    g_cfg.spinbot = false;
    g_cfg.no_recoil = false;
    g_cfg.radar = false;
    g_cfg.crosshair = false;
    g_cfg.bypass = false;
    // bypass off => restaura/limpa ocultação conforme implementação
}
