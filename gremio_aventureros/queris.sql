PRAGMA foreign_keys = ON;

-- 1) Tablas y conteos rápidos (sanidad)
SELECT name, type FROM sqlite_master WHERE type IN ('table','index') ORDER BY type, name;
SELECT (SELECT COUNT(*) FROM heroes)     AS cant_heroes,
       (SELECT COUNT(*) FROM misiones)   AS cant_misiones,
       (SELECT COUNT(*) FROM monstruos)  AS cant_monstruos;

-- 2) Héroes
SELECT * FROM heroes ORDER BY nivel_experiencia DESC, nombre;

-- 3) Misiones
SELECT * FROM misiones ORDER BY nivel_dificultad DESC, nombre;

-- 4) Monstruos
SELECT * FROM monstruos ORDER BY nivel_amenaza DESC, nombre;

-- 5) Héroes por misión (agrupados)
SELECT  m.id AS mision_id,
        m.nombre AS mision,
        GROUP_CONCAT(h.nombre, ', ') AS heroes
FROM misiones m
JOIN misiones_heroes mh ON mh.mision_id = m.id
JOIN heroes h ON h.id = mh.heroe_id
GROUP BY m.id
ORDER BY m.id;

-- 6) Monstruos por misión (agrupados)
SELECT  m.id AS mision_id,
        m.nombre AS mision,
        GROUP_CONCAT(mo.nombre, ', ') AS monstruos
FROM misiones m
JOIN misiones_monstruos mm ON mm.mision_id = m.id
JOIN monstruos mo ON mo.id = mm.monstruo_id
GROUP BY m.id
ORDER BY m.id;

-- 7) “Oro potencial” por héroe (suma de recompensas donde participa)
SELECT  h.nombre AS heroe,
        SUM(m.recompensa) AS oro_potencial
FROM heroes h
JOIN misiones_heroes mh ON mh.heroe_id = h.id
JOIN misiones m ON m.id = mh.mision_id
GROUP BY h.id
ORDER BY oro_potencial DESC, heroe;

-- 8) Misiones de alta dificultad (>=4) con sus héroes y monstruos
SELECT  m.id,
        m.nombre,
        m.nivel_dificultad,
        m.localizacion,
        COALESCE(GROUP_CONCAT(DISTINCT h.nombre), '-') AS heroes,
        COALESCE(GROUP_CONCAT(DISTINCT mo.nombre), '-') AS monstruos
FROM misiones m
LEFT JOIN misiones_heroes mh ON mh.mision_id = m.id
LEFT JOIN heroes h ON h.id = mh.heroe_id
LEFT JOIN misiones_monstruos mm ON mm.mision_id = m.id
LEFT JOIN monstruos mo ON mo.id = mm.monstruo_id
WHERE m.nivel_dificultad >= 4
GROUP BY m.id
ORDER BY m.nivel_dificultad DESC;

-- 9) Chequeo de integridad: ¿hay filas puente sin padre?
SELECT 'mh_sin_mision' AS tipo, mh.mision_id, mh._
