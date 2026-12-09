# firefox-profile

Configuración versionada de Firefox (perfil `i026w4c0.default-release`).

## Uso
1. Cierra Firefox.
2. `./install.sh` (respalda archivos existentes y crea symlinks en el perfil).
3. Abre Firefox.

## Contenido
- `user.js`: preferencias
- `chrome/userChrome.css`, `chrome/userContent.css`: estilos de UI y contenido
- `containers.json`: contenedores (opcional)

## Nunca versionar
`logins.json`, `key4.db`, `cookies.sqlite`, `places.sqlite`, `prefs.js`, `sessionstore*`, `storage/`.

## Extensiones
Se instalan desde AMO; lista aquí:
- (pendiente)
