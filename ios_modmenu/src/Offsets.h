#pragma once
#include <cstdint>

// Target: com.dts.freefireth 1.135.1 (2019121487) iOS arm64 IL2CPP (metadata v31)
// Fonte dos offsets abaixo: dump.cs enviado por He (pode ser de outra versão; validar no 1.135.1).
// Onde não bateu com segurança, ficou TODO.

namespace Offsets {
    // Metadata (confirmado do pacote 1.135.1)
    constexpr uint32_t kMetadataMagic = 0xFAB11BAF;
    constexpr uint32_t kMetadataVersion = 31;

    // UnityEngine.Camera (do dump.cs enviado)
    uintptr_t Camera_get_main          = 0x8D444B8; // Camera.get_main()
    uintptr_t Camera_get_current       = 0x8D444F8; // Camera.get_current()
    uintptr_t Camera_WorldToScreen     = 0x8D439C4; // Camera.WorldToScreenPoint(Vector3, MonoOrStereoscopicEye)
    uintptr_t Camera_WorldToViewport   = 0x8D43AC4; // Camera.WorldToViewportPoint
    uintptr_t Camera_ViewportToWorld   = 0x8D43BC4; // Camera.ViewportToWorldPoint
    uintptr_t Camera_ScreenPointToRay  = 0x8D4442C; // Camera.ScreenPointToRay(Vector3)

    // Player / gameplay (do dump.cs enviado; nomes obfuscados - validar na v1.135.1)
    uintptr_t GetLocalPlayerOrObServer = 0x5DB5B98; // GameFacade.GetLocalPlayerOrObServer() (static)
    uintptr_t Player_get_IsDead        = 0x5DE68A4; // AttackableBaseLevelObject.get_IsDead()
    uintptr_t Player_IsVisible         = 0x5B21214; // Player.IsVisible()
    uintptr_t Player_IsVisibleByFlag   = 0x5B21278; // Player.IsVisibleByFlag(uint)
    uintptr_t Player_get_TeamIndex     = 0x5B15994; // Player.get_TeamIndex()
    uintptr_t Player_get_Health        = 0x0; // TODO (nome obfuscado no dump)
    uintptr_t Player_get_MaxHealth     = 0x0; // TODO
    uintptr_t Player_get_Team          = 0x0; // TODO (usar TeamIndex por enquanto)
    uintptr_t Player_get_Position      = 0x0; // TODO
    uintptr_t Player_GetBonePosition   = 0x0; // TODO
    uintptr_t LocalPlayer_Get          = 0x5DB5B98; // alias: GetLocalPlayerOrObServer

    // Weapon / recoil (TODO)
    uintptr_t Weapon_get_Recoil        = 0x0; // TODO
    uintptr_t Weapon_SetRecoil         = 0x0; // TODO

    // Field offsets (TODO)
    uintptr_t f_Player_Health          = 0x0;
    uintptr_t f_Player_TeamID          = 0x0;
    uintptr_t f_Player_BoneArray       = 0x0;
}