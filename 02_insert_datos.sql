-- ==========================================
-- PUNTO 2
-- PELICULAS
-- ==========================================

INSERT INTO peliculas (id, nombre, anno) VALUES
(1, 'Akira', 1988),
(2, 'The Fly', 1986),
(3, 'A Clockwork Orange', 1971),
(4, 'Tonari no Totoro', 1988),
(5, 'Billy Madison', 1995);

-- ==========================================
-- TAGS
-- ==========================================

INSERT INTO tags (id, tag) VALUES
(1, 'Sci Fi'),
(2, 'Horror'),
(3, 'Dystopian'),
(4, 'Anime'),
(5, 'Comedia');

-- ==========================================
-- RELACIONES
-- ==========================================

INSERT INTO pelicula_tag (pelicula_id, tag_id) VALUES
(1,1),
(1,3),
(1,4),
(2,1),
(2,2);

-- ==========================================
-- PUNTO 5
-- USUARIOS
-- ==========================================

INSERT INTO usuarios (id, nombre, edad) VALUES
(1, 'Matias', 41),
(2, 'Camila', 28),
(3, 'Diego', 35),
(4, 'Fernanda', 22),
(5, 'Ignacio', 30);

-- ==========================================
-- PREGUNTAS
-- ==========================================

INSERT INTO preguntas (id, pregunta, respuesta_correcta) VALUES
(1, '¿Capital de Chile?', 'Santiago'),
(2, '¿Cuánto es 2+2?', '4'),
(3, '¿Color del cielo?', 'Azul'),
(4, '¿Planeta más grande?', 'Jupiter'),
(5, '¿Lenguaje de esta prueba?', 'SQL');

-- ==========================================
-- RESPUESTAS
-- ==========================================

INSERT INTO respuestas (id, respuesta, usuario_id, pregunta_id) VALUES
-- Pregunta 1: 2 correctas
(1, 'Santiago', 1, 1),
(2, 'Santiago', 2, 1),

-- Pregunta 2: 1 correcta
(3, '4', 3, 2),

-- Pregunta 3: incorrecta
(4, 'Verde', 4, 3),

-- Pregunta 4: incorrecta
(5, 'Marte', 5, 4),

-- Pregunta 5: incorrecta
(6, 'Python', 1, 5);