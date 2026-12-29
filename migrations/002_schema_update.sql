-- ============================================================
-- MIGRACIÓN 002: Columnas adicionales requeridas por el flujo n8n
-- ============================================================

-- movimientos_bancarios: origen del archivo y texto OCR extraído
ALTER TABLE movimientos_bancarios
  ADD COLUMN IF NOT EXISTS origen_archivo VARCHAR(255),
  ADD COLUMN IF NOT EXISTS texto_ocr      TEXT,
  ADD COLUMN IF NOT EXISTS cuenta_id      VARCHAR(50);

-- conciliaciones: campos de resultado que guarda el flujo n8n
ALTER TABLE conciliaciones
  ADD COLUMN IF NOT EXISTS cliente_id           UUID REFERENCES clientes(cliente_id),
  ADD COLUMN IF NOT EXISTS regla_aplicada       VARCHAR(100),
  ADD COLUMN IF NOT EXISTS resultado            VARCHAR(20),
  ADD COLUMN IF NOT EXISTS causa_excepcion      VARCHAR(100),
  ADD COLUMN IF NOT EXISTS diferencia_monto     NUMERIC(14,2),
  ADD COLUMN IF NOT EXISTS diferencia_dias      INT,
  ADD COLUMN IF NOT EXISTS tiempo_conciliacion_ms INT;

-- resultados_conciliacion: campos adicionales del flujo n8n
-- cuenta_id se define como VARCHAR(50) porque el OCR extrae la cuenta como string de dígitos
ALTER TABLE resultados_conciliacion
  ADD COLUMN IF NOT EXISTS fecha      DATE,
  ADD COLUMN IF NOT EXISTS cuenta_id  VARCHAR(50);

-- erp_cxc_cxp: columna tipo seleccionada en "Buscar candidatos ERP"
ALTER TABLE erp_cxc_cxp
  ADD COLUMN IF NOT EXISTS tipo VARCHAR(20) DEFAULT 'cxc';
