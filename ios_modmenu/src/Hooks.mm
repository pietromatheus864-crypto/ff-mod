#import <substrate.h>
#import <mach-o/dyld.h>
#import "Config.h"
#import "Offsets.h"

// Base do UnityFramework (arm64). Ajustar nome se necessário.
__attribute__((unused)) static uintptr_t GetUnityBase() {
    return (uintptr_t)_dyld_get_image_header(0); // TODO: localizar imagem "UnityFramework" corretamente
}

__attribute__((unused)) static uintptr_t RVA(uintptr_t off) {
    if (!off) return 0;
    return GetUnityBase() + off;
}

// TODO: implementar usando offsets reais dumpados
// Exemplos de assinatura (ajustar conforme dump):
// static bool (*orig_get_IsDead)(void *self);
// static int  (*orig_get_Team)(void *self);

__attribute__((unused)) static void HideInjectedFiles() {
    // TODO: ocultar dylibs/arquivos injetados (depende do ambiente/jb)
    // Chamado automaticamente quando bypass = ON
}

__attribute__((unused)) static void RestoreInjectedFilesVisibility() {
    // TODO: restaurar estado
}

__attribute__((unused)) static void OnBypassChanged(bool enabled) {
    if (enabled) HideInjectedFiles();
    else RestoreInjectedFilesVisibility();
}

// Exemplo de hook (recoil) - requer offset real
// void (*orig_Weapon_Update)(void *self);
// void hk_Weapon_Update(void *self) {
//     orig_Weapon_Update(self);
//     if (g_cfg.no_recoil && Offsets::f_Player_Health /* placeholder */) {
//         // aplicar redução de recoil
//     }
// }

__attribute__((constructor))
static void InitHooks() {
    // Aguardar carregamento do UnityFramework
    // MSHookFunction((void*)RVA(Offsets::Weapon_SetRecoil), (void*)hk_Weapon_Update, (void**)&orig_Weapon_Update);
}
