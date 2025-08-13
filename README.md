# Ecuador Express – DDL (Semana 9)

Script de definición de la base de datos **ecuadorexpress** (MySQL/MariaDB).  
Incluye tablas, PK, FK e índices. Probado en phpMyAdmin con cotejamiento `utf8mb4_general_ci`.

## Cómo importar
1. Abrir phpMyAdmin → seleccionar o crear la BD `ecuadorexpress`.
2. Ir a **Importar** → elegir `ecuadorexpress.sql` → **Continuar**.
3. Verificar tablas y relaciones.

## Archivo
- Script DDL: [`ecuadorexpress.sql`](./ecuadorexpress.sql)

## Notas
- Motor: InnoDB  
- Collation recomendado: `utf8mb4_general_ci`  
- Si aparece error de collation, crea la BD manualmente con ese collation e importa el script.
