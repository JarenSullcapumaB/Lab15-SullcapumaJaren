CREATE TABLE IF NOT EXISTS alumnos (
  id BIGINT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  carrera VARCHAR(100) NOT NULL
);

INSERT IGNORE INTO alumnos (id, nombre, carrera) VALUES
  (1, 'Ana Torres', 'Ingenieria de Sistemas'),
  (2, 'Luis Rojas', 'Ingenieria Industrial'),
  (3, 'Maria Vega', 'Administracion');

SELECT id, nombre, carrera FROM alumnos ORDER BY id;
