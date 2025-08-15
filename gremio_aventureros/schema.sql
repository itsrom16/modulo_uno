-- Activa llaves foráneas en SQLite
PRAGMA foreign_keys = ON;

-- =======================
-- TABLAS PRINCIPALES
-- =======================

CREATE TABLE IF NOT EXISTS heroes (
  id                INTEGER PRIMARY KEY,
  nombre            TEXT    NOT NULL,
  clase             TEXT    NOT NULL,     -- p.ej. Guerrero, Mago, Arquero
  nivel_experiencia INTEGER NOT NULL CHECK (nivel_experiencia >= 1)
);

CREATE TABLE IF NOT EXISTS misiones (
  id               INTEGER PRIMARY KEY,
  nombre           TEXT    NOT NULL,
  nivel_dificultad INTEGER NOT NULL CHECK (nivel_dificultad BETWEEN 1 AND 5),
  localizacion     TEXT    NOT NULL,
  recompensa       INTEGER NOT NULL CHECK (recompensa >= 0) -- oro
);

CREATE TABLE IF NOT EXISTS monstruos (
  id             INTEGER PRIMARY KEY,
  nombre         TEXT    NOT NULL,
  tipo           TEXT    NOT NULL,   -- p.ej. Dragón, Goblin, No-muerto
  nivel_amenaza  INTEGER NOT NULL CHECK (nivel_amenaza BETWEEN 1 AND 5)
);

-- =======================
-- TABLAS PUENTE (M:N)
-- =======================

CREATE TABLE IF NOT EXISTS misiones_heroes (
  mision_id INTEGER NOT NULL,
  heroe_id  INTEGER NOT NULL,
  PRIMARY KEY (mision_id, heroe_id),
  FOREIGN KEY (mision_id) REFERENCES misiones(id) ON UPDATE CASCADE ON DELETE CASCADE,
  FOREIGN KEY (heroe_id)  REFERENCES heroes(id)  ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS misiones_monstruos (
  mision_id   INTEGER NOT NULL,
  monstruo_id INTEGER NOT NULL,
  PRIMARY KEY (mision_id, monstruo_id),
  FOREIGN KEY (mision_id)   REFERENCES misiones(id)   ON UPDATE CASCADE ON DELETE CASCADE,
  FOREIGN KEY (monstruo_id) REFERENCES monstruos(id)  ON UPDATE CASCADE ON DELETE CASCADE
);

-- =======================
-- ÍNDICES ÚTILES
-- =======================
CREATE INDEX IF NOT EXISTS idx_heroes_nombre            ON heroes(nombre);
CREATE INDEX IF NOT EXISTS idx_monstruos_nombre         ON monstruos(nombre);
CREATE INDEX IF NOT EXISTS idx_misiones_nombre          ON misiones(nombre);
CREATE INDEX IF NOT EXISTS idx_misiones_heroes_heroe    ON misiones_heroes(heroe_id);
CREATE INDEX IF NOT EXISTS idx_misiones_monstruos_mons  ON misiones_monstruos(monstruo_id);
