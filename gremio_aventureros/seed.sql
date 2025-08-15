PRAGMA foreign_keys = ON;

-- HÉROES
INSERT INTO heroes (nombre, clase, nivel_experiencia) VALUES
('Arthas',  'Guerrero', 5),
('Lina',    'Mago',     3),
('Valeera', 'Arquero',  4);

-- MONSTRUOS
INSERT INTO monstruos (nombre, tipo, nivel_amenaza) VALUES
('Grom',   'Orco',       3),
('Smaug',  'Dragón',     5),
('Ghoul',  'No-muerto',  2);

-- MISIONES
INSERT INTO misiones (nombre, nivel_dificultad, localizacion, recompensa) VALUES
('Rescate en el bosque', 2, 'Bosque Oscuro', 150),
('Asalto al volcán',     5, 'Monte Ígneo',  1000);

-- RELACIONES HÉROES↔MISIONES
INSERT INTO misiones_heroes (mision_id, heroe_id) VALUES
(1,1), (1,2), (2,1), (2,3);

-- RELACIONES MONSTRUOS↔MISIONES
INSERT INTO misiones_monstruos (mision_id, monstruo_id) VALUES
(1,3),  -- Ghoul en "Rescate en el bosque"
(2,1),  -- Grom en "Asalto al volcán"
(2,2);  -- Smaug en "Asalto al volcán"
