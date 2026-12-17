CREATE TABLE medicine_stock_settings (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    pharmacy_id BIGINT NOT NULL,
    medicine_id BIGINT NOT NULL,

    -- Values are in normalized inventory units.
    minimum_stock INTEGER  NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 0,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_by BIGINT,

    updated_at TIMESTAMPTZ,
    updated_by BIGINT,

    CONSTRAINT fk_stock_settings_pharmacy
        FOREIGN KEY (pharmacy_id)
        REFERENCES pharmacy(id),

    CONSTRAINT fk_stock_settings_medicine
        FOREIGN KEY (medicine_id)
        REFERENCES medicine(id),

    CONSTRAINT uq_pharmacy_medicine_settings
        UNIQUE (pharmacy_id, medicine_id),

    CONSTRAINT chk_minimum_stock
        CHECK (minimum_stock >= 0),

    CONSTRAINT chk_reorder_level
        CHECK (reorder_level >= minimum_stock)
);

-- Indexes for medicine_stock_settings
CREATE INDEX idx_stock_settings_medicine ON medicine_stock_settings(medicine_id);
