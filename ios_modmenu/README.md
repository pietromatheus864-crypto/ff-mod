# Painel FF v1 (iOS, arm64)

Painel/mod menu para `com.dts.freefireth` v1.135.1 (Unity IL2CPP, metadata v31).

## O que já está pronto
- UI do painel (preto/vermelho) com toggles
- Botão `PANIC / DESLIGAR TUDO` (desliga tudo e reseta estado)
- Bypass com ação automática de ocultar arquivos injetados ao ativar
- Config central (`Config.h`) com todas as opções
- Tabela de offsets (`Offsets.h`) com campos/métodos alvo (TODO)

## O que falta pra funcionar de verdade
1. **Dump IL2CPP** desse build (UnityFramework + global-metadata.dat) para obter RVAs/offsets reais.
2. Preencher `src/Offsets.h` com os offsets dumpados.
3. Implementar hooks em `src/Hooks.mm` (aimbot, esp, no recoil, etc.) usando os offsets reais.
4. Compilar com Theos como tweak `.dylib` e injetar no aparelho (jailbreak/rootless ou ambiente compatível).

## Importante
- Sem offsets reais do dump, as funções de cheat não têm como operar no alvo correto.
- O `bypass/ocultar arquivos injetados` depende do ambiente de injeção (jailbreak/trollstore) e precisa de implementação específica.

## Arquivos
- `src/Menu.mm` - UI
- `src/Config.h` - estado/config
- `src/Offsets.h` - offsets (TODO)
- `src/Hooks.mm` - hooks (TODO)
- `../painel_ff_v1_spec.json` - spec/config consolidada
