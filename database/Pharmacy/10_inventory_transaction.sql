CREATE TABLE inventory_transaction (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    pharmacy_id BIGINT NOT NULL,
    batch_id BIGINT NOT NULL,

    -- Type of transaction, e.g., PURCHASE, SALE, ADJUSTMENT_IN, ADJUSTMENT_OUT, etc.
    transaction_type VARCHAR(30) NOT NULL,

    -- Reference to the source table of the transaction, e.g., purchase_invoice, sale_invoice, adjustment, etc.
    reference_type VARCHAR(30) NOT NULL,
    reference_id BIGINT NOT NULL,

    -- Positive = stock received.
    -- Negative = stock issued.
    quantity_change INTEGER NOT NULL,

    -- Cost per inventory unit, if available.
    unit_cost NUMERIC(14,4),

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_by BIGINT,

    CONSTRAINT fk_transaction_pharmacy
        FOREIGN KEY (pharmacy_id)
        REFERENCES pharmacy(id),

    CONSTRAINT fk_transaction_batch
        FOREIGN KEY (batch_id)
        REFERENCES medicine_batch(id),

   

    CONSTRAINT chk_transaction_quantity
        CHECK (quantity_change <> 0),

    CONSTRAINT chk_transaction_cost
        CHECK (unit_cost IS NULL OR unit_cost >= 0)
);

-- Indexes for inventory_transaction
CREATE INDEX idx_inventory_transaction_batch_date ON inventory_transaction(pharmacy_id, batch_id, created_at);
CREATE INDEX idx_inventory_transaction_batch ON inventory_transaction(batch_id);
CREATE INDEX idx_inventory_transaction_reference ON inventory_transaction(reference_type, reference_id);
