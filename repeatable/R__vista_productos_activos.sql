CREATE OR REPLACE VIEW vista_productos_activos AS
SELECT p.nombre, p.precio, c.nombre AS categoria, p.stock
FROM productos p
JOIN categorias c ON p.id_categoria = c.id
WHERE p.activo = true;