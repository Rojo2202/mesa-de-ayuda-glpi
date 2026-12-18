# Mesa de ayuda IT con GLPI + Docker

Laboratorio de una **mesa de ayuda** funcional: sistema de tickets, inventario de equipos y base de conocimiento, desplegado con Docker en pocos minutos.

## Qué demuestra
- Gestión de incidentes y solicitudes (tickets, prioridades, categorías, SLA).
- Inventario de activos (PCs, impresoras, usuarios).
- Base de conocimiento con soluciones a problemas frecuentes.
- Despliegue con contenedores (Docker Compose) y documentación reproducible.
- Script de diagnóstico en Bash para adjuntar a los tickets.

## Requisitos
- Docker Desktop (o Docker + Docker Compose en Linux).

## Puesta en marcha
```bash
git clone https://github.com/Rojo2202/mesa-de-ayuda-glpi.git
cd mesa-de-ayuda-glpi
docker compose up -d
```
Abrí http://localhost:8080 y completá el asistente de instalación:
- Servidor SQL: `db` · Usuario: `glpi` · Contraseña: la de `docker-compose.yml` · Base: `glpi`.

> Cambiá las contraseñas de `docker-compose.yml` antes de usarlo fuera de un laboratorio y cambiá las credenciales por defecto de GLPI al terminar la instalación.

## Qué hacer después de instalar
1. Crear entidades, categorías y usuarios de prueba.
2. Cargar los tickets de `docs/tickets-ejemplo.md` y resolverlos documentando la solución.
3. Crear 3 artículos en la base de conocimiento.
4. Tomar capturas y guardarlas en `docs/capturas/`.

## Capturas

**Tickets resueltos**

![Lista de tickets cerrados](docs/capturas/tickets-cerrados.png)

**Ticket con solución documentada**

![Ticket resuelto](docs/capturas/solucion.png)

**Base de conocimiento**

![Base de conocimiento](docs/capturas/base-de-conocimiento.png)

## Script de diagnóstico
```bash
./scripts/diagnostico_pc.sh
```

## Próximos pasos
- Integrar Active Directory / LDAP de laboratorio.
- Configurar notificaciones por mail y SLA.

## Autor
Agustín Calderón · [LinkedIn](https://www.linkedin.com/in/agustin-calderon-dev/)
