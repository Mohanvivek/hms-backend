CREATE TABLE medicine_batch (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    medicine_id BIGINT NOT NULL,

    batch_no VARCHAR(50) NOT NULL,
    expiry_date DATE NOT NULL,

    -- Number of inventory units represented by the pack MRP.
    -- Tablet strip = 10; syrup bottle = 1.
    count INTEGER NOT NULL,

    -- MRP per labelled retail pack.
    mrp NUMERIC(12,2) NOT NULL,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_by BIGINT,

    CONSTRAINT fk_batch_medicine
        FOREIGN KEY (medicine_id)
        REFERENCES medicine(id),

    CONSTRAINT uq_medicine_batch_number
        UNIQUE (medicine_id, batch_no),

    -- Required for composite foreign keys from invoice items.
    CONSTRAINT uq_batch_id_medicine
        UNIQUE (id, medicine_id),

    CONSTRAINT chk_batch_count
        CHECK (count > 0),

    CONSTRAINT chk_batch_mrp
        CHECK (mrp >= 0)
);

-- Indexes for medicine_batch
CREATE INDEX idx_batch_medicine_expiry ON medicine_batch(medicine_id, expiry_date);
