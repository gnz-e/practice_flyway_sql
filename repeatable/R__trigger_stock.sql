-- Función
CREATE OR REPLACE FUNCTION verificar_stock()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.stock < 5 THEN
        RAISE NOTICE 'Stock bajo';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Trigger
DROP TRIGGER IF EXISTS trg_verificar_stock ON productos;

CREATE TRIGGER trg_verificar_stock
BEFORE INSERT OR UPDATE ON productos
FOR EACH ROW
EXECUTE FUNCTION verificar_stock();