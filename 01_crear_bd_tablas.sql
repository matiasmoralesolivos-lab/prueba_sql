-- ==========================================
-- PUNTO 1
-- CREACION DEL PRIMER MODELO
-- ==========================================

CREATE TABLE peliculas (
    id INTEGER PRIMARY KEY,
    nombre VARCHAR(255),
    anno INTEGER
);

CREATE TABLE tags (
    id INTEGER PRIMARY KEY,
    tag VARCHAR(32)
);

CREATE TABLE pelicula_tag (
    pelicula_id INTEGER,
    tag_id INTEGER,

    PRIMARY KEY (pelicula_id, tag_id),

    FOREIGN KEY (pelicula_id)
        REFERENCES peliculas(id),

    FOREIGN KEY (tag_id)
        REFERENCES tags(id)
);


-- ==========================================
-- PUNTO 4
-- CREACION DEL SEGUNDO MODELO
-- Usuarios, Preguntas y Respuestas
-- ==========================================

CREATE TABLE usuarios (
    id INTEGER PRIMARY KEY,
    nombre VARCHAR(255),
    edad INTEGER
);

CREATE TABLE preguntas (
    id INTEGER PRIMARY KEY,
    pregunta VARCHAR(255),
    respuesta_correcta VARCHAR
);

CREATE TABLE respuestas (
    id INTEGER PRIMARY KEY,
    respuesta VARCHAR(255),
    usuario_id INTEGER,
    pregunta_id INTEGER,

    FOREIGN KEY (usuario_id)
        REFERENCES usuarios(id),

    FOREIGN KEY (pregunta_id)
        REFERENCES preguntas(id)
);