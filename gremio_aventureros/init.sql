PRAGMA foreign_keys = ON;

-- =======================
-- DROP opcional (por si ya existe algo a medias)
-- =======================
DROP TABLE IF EXISTS misiones_monstruos;
DROP TABLE IF EXISTS misiones_heroes;
DROP TABLE IF EXISTS monstruos;
DROP TABLE IF EXISTS misiones;
DROP TABLE IF EXISTS heroes;

-- =======================
-- TABLAS PRINCIPALES
-- =======================
CREATE TABLE heroes (
  id                INTEGER PRIMARY KEY,
  nombre            TEXT    NOT NULL,
  clase             TEXT    NOT NULL,
  nivel_experiencia INTEGER NOT NULL CHECK (nivel_experiencia >= 1)
);

CREATE TABLE misiones (
  id               INTEGER PRIMARY KEY,
  nombre           TEXT    NOT NULL,
  nivel_dificultad INTEGER NOT NULL CHECK (nivel_dificultad BETWEEN 1 AND 5),
  localizacion     TEXT    NOT NULL,
  recompensa       INTEGER NOT NULL CHECK (recompensa >= 0)
);

CREATE TABLE monstruos (
  id             INTEGER PRIMARY KEY,
  nombre         TEXT    NOT NULL,
  tipo           TEXT    NOT NULL,
  nivel_amenaza  INTEGER NOT NULL CHECK (nivel_amenaza BETWEEN 1 AND 5)
);

-- =======================
-- TABLAS PUENTE
-- =======================
CREATE TABLE misiones_heroes (
  mision_id INTEGER NOT NULL,
  heroe_id  INTEGER NOT NULL,
  PRIMARY KEY (mision_id, heroe_id),
  FOREIGN KEY (mision_id) REFERENCES misiones(id) ON UPDATE CASCADE ON DELETE CASCADE,
  FOREIGN KEY (heroe_id)  REFERENCES heroes(id)  ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE misiones_monstruos (
  mision_id   INTEGER NOT NULL,
  monstruo_id INTEGER NOT NULL,
  PRIMARY KEY (mision_id, monstruo_id),
  FOREIGN KEY (mision_id)   REFERENCES misiones(id)   ON UPDATE CASCADE ON DELETE CASCADE,
  FOREIGN KEY (monstruo_id) REFERENCES monstruos(id)  ON UPDATE CASCADE ON DELETE CASCADE
);

-- =======================
-- ÍNDICES
-- =======================
CREATE INDEX idx_heroes_nombre            ON heroes(nombre);
CREATE INDEX idx_monstruos_nombre         ON monstruos(nombre);
CREATE INDEX idx_misiones_nombre          ON misiones(nombre);
CREATE INDEX idx_misiones_heroes_heroe    ON misiones_heroes(heroe_id);
CREATE INDEX idx_misiones_monstruos_mons  ON misiones_monstruos(monstruo_id);

-- =======================
-- DATOS DE EJEMPLO
-- =======================
INSERT INTO heroes (nombre, clase, nivel_experiencia) VALUES
('Arthas',  'Guerrero', 5),
('Lina',    'Mago',     3),
('Valeera', 'Arquero',  4);

INSERT INTO monstruos (nombre, tipo, nivel_amenaza) VALUES
('Grom',   'Orco',       3),
('Smaug',  'Dragón',     5),
('Ghoul',  'No-muerto',  2);

INSERT INTO misiones (nombre, nivel_dificultad, localizacion, recompensa) VALUES
('Rescate en el bosque', 2, 'Bosque Oscuro', 150),
('Asalto al volcán',     5, 'Monte Ígneo',  1000);

INSERT INTO misiones_heroes (mision_id, heroe_id) VALUES
(1,1), (1,2), (2,1), (2,3);

INSERT INTO misiones_monstruos (mision_id, monstruo_id) VALUES
(1,3), (2,1), (2,2);
