-- ==========================================
-- PUNTO 3
-- Cantidad de tags por pelicula
-- ==========================================

SELECT
    p.nombre,
    COUNT(pt.tag_id) AS cantidad_tags
FROM peliculas p
LEFT JOIN pelicula_tag pt
    ON p.id = pt.pelicula_id
GROUP BY p.id, p.nombre
ORDER BY p.id;



-- ==========================================
-- REQUERIMIENTO 6
-- Cantidad de respuestas correctas por usuario
-- ==========================================
SELECT
    u.nombre,
    COUNT(
        CASE
            WHEN r.respuesta = p.respuesta_correcta THEN 1
        END
    ) AS respuestas_correctas
FROM usuarios u
LEFT JOIN respuestas r
    ON u.id = r.usuario_id
LEFT JOIN preguntas p
    ON r.pregunta_id = p.id
GROUP BY u.id, u.nombre
ORDER BY u.id;

-- ==========================================
-- REQUERIMIENTO 7
-- Cantidad de usuarios que respondieron
-- correctamente cada pregunta
-- ==========================================

SELECT
    p.pregunta,
    COUNT(
        DISTINCT CASE
            WHEN r.respuesta = p.respuesta_correcta
            THEN r.usuario_id
        END
    ) AS usuarios_correctos
FROM preguntas p
LEFT JOIN respuestas r
    ON p.id = r.pregunta_id
GROUP BY p.id, p.pregunta
ORDER BY p.id;
