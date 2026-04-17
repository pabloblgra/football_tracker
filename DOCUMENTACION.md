# Memoria técnica - Football Tracker

He elegido **Ruby on Rails 7** para hacer esta prueba porque es el framework que mejor manejo y, además, sé que es el stack que utilizáis vosotros. Me parece la opción más lógica para montar algo que funcione bien y sea fácil de mantener por vuestro equipo.

### Notas sobre el diseño:
- **Arquitectura:** He montado un monolito porque para una app de este tamaño no tiene sentido complicarse con microservicios o frontends separados en React. Con **Hotwire** la web va súper fluida y se siente moderna sin añadir complejidad extra.
- **La API de fútbol:** He metido toda la lógica de la API en un "Service Object" (`FootballApiService`). Está configurado para usar la temporada 2023 porque así me aseguro de que la API gratuita devuelva datos completos y se puedan ver los partidos terminados con sus detalles.
- **Resiliencia:** Como la API gratuita tiene un límite de 100 peticiones al día, he puesto una caché de 12 horas. Si aun así se agotan las peticiones, el controlador inyecta unos datos de prueba (Mocks) para que podáis seguir probando la interfaz y el calendario sin que la app se quede vacía.
- **Reglas de negocio:** El límite de 5 equipos por usuario está validado en el modelo y tiene sus propios tests en RSpec para asegurar que no se rompa.
