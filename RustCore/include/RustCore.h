#ifndef RUST_CORE_H
#define RUST_CORE_H

#include <stdint.h>
#include <stdbool.h>

#ifdef __cplusplus
extern "C" {
#endif

// Inicializa o cliente com o pairing file (.plist) importado pelo usuario.
bool ext_bridge_init(const char* pairing_path);

// Retorna true se o tunel/lockdown estiver pronto para operacoes de container.
bool ext_bridge_is_ready(void);

// Libera recursos internos do bridge.
void ext_bridge_shutdown(void);

#ifdef __cplusplus
}
#endif

#endif
