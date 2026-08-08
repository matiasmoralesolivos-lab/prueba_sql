
-- ==========================================
-- REQUERIMIENTO 8
-- Borrado en cascada
-- ==========================================

-- 1. Eliminar la FK actual
ALTER TABLE respuestas
DROP CONSTRAINT respuestas_usuario_id_fkey;

-- 2. Crear nuevamente la FK con CASCADE
ALTER TABLE respuestas
ADD CONSTRAINT respuestas_usuario_id_fkey
FOREIGN KEY (usuario_id)
REFERENCES usuarios(id)
ON DELETE CASCADE;

-- Verificar respuestas antes del borrado
SELECT *
FROM respuestas;


DELETE FROM usuarios
WHERE id = 1;


-- ==========================================
-- REQUERIMIENTO 9
-- Restriccion de edad
-- ==========================================

ALTER TABLE usuarios
ADD CONSTRAINT usuarios_edad_check
CHECK (edad >= 18);


-- ==========================================
-- REQUERIMIENTO 10
-- Agregar email unico
-- ==========================================

ALTER TABLE usuarios
ADD COLUMN email VARCHAR(255) UNIQUE;