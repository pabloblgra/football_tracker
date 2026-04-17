# Football Tracker ⚽

Esta es mi solución para la prueba técnica. Sirve para seguir equipos de fútbol, ver sus últimos resultados y gestionar favoritos.

## Instrucciones de instalación

### Instalación Local
Si prefieres correrlo en tu máquina:
1. Instala las gemas de Ruby: `bundle install`
2. Instala los paquetes de Node: `pnpm install` (o npm install)
3. Configura la base de datos: `bin/rails db:setup`
4. Arranca el servidor: `bin/dev`
5. Abre: `http://localhost:3000`

Para lanzar los tests: `bundle exec rspec`

## Características principales
- **Buscador de equipos:** Integrado con la API pública.
- **Favoritos:** Límite de 5 equipos por usuario.
- **Dashboard dual:** Puedes ver los partidos en lista o en un calendario interactivo.
