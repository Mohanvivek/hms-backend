CREATE TABLE inventory_stock (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    pharmacy_id BIGINT NOT NULL,
    batch_id BIGINT NOT NULL,

    quantity_on_hand INTEGER NOT NULL DEFAULT 0,
    
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_by BIGINT,

    updated_at TIMESTAMPTZ,
    updated_by BIGINT,

    CONSTRAINT fk_stock_pharmacy
        FOREIGN KEY (pharmacy_id)
        REFERENCES pharmacy(id),

    CONSTRAINT fk_stock_batch
        FOREIGN KEY (batch_id)
        REFERENCES medicine_batch(id),

    CONSTRAINT uq_pharmacy_batch_stock
        UNIQUE (pharmacy_id, batch_id),

    CONSTRAINT chk_stock_on_hand
        CHECK (quantity_on_hand >= 0)
);

-- Indexes for inventory_stock
CREATE INDEX idx_inventory_stock_batch ON inventory_stock(batch_id);
